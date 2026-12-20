#!/usr/bin/env bash
# Rough cut of the ELLEVA 60 s film from 14 generated clips.
#
# Put the clips in ./clips as shot01.mp4 ... shot14.mp4 (any resolution, any fps).
# Optional: ./audio/music.wav (or .mp3), the finished sound stem, 60 s.
# Optional: HEADLINE_FONT / CAPS_FONT env vars pointing at .ttf files
#           (e.g. Playfair Display Italic, Montserrat). Defaults to system serifs.
#
# Each clip is trimmed from IN seconds in, conformed to 3840x2160 @ 24 fps,
# joined with 0.5 s crossfades, then the official logo and end-card text are
# laid over the last 3 seconds. Output: ./out/elleva-60s.mp4
set -euo pipefail
cd "$(dirname "$0")"

# Slot lengths from the storyboard (sum = 60 s) and where to start in each clip.
DUR=(3 2 3 3 5 7 4 6 4 4 6 6 4 3)
IN=( 1 1 1 1 1 1 1 1 1 1 1 1 1 1)   # edit per shot after reviewing the takes
XF=0.5
W=3840; H=2160
HEADLINE_FONT="${HEADLINE_FONT:-/usr/share/fonts/truetype/liberation/LiberationSerif-Italic.ttf}"
CAPS_FONT="${CAPS_FONT:-/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf}"
GOLD="0xD9A441"

mkdir -p out
inputs=(); filters=""
n=${#DUR[@]}
for ((i=0; i<n; i++)); do
  f=$(printf "clips/shot%02d.mp4" $((i+1)))
  [[ -f $f ]] || { echo "missing $f" >&2; exit 1; }
  inputs+=(-i "$f")
  # every clip but the last carries XF of overlap for the crossfade
  len=$(awk -v d="${DUR[i]}" -v x="$XF" -v last=$((i==n-1)) 'BEGIN{print last?d:d+x}')
  filters+="[$i:v]trim=start=${IN[i]}:duration=$len,setpts=PTS-STARTPTS,fps=24,"
  filters+="scale=$W:$H:force_original_aspect_ratio=increase,crop=$W:$H,setsar=1,format=yuv420p[v$i];"
done

# crossfade chain: offset_k = sum of slots 1..k
prev="v0"; acc=0
for ((i=1; i<n; i++)); do
  acc=$((acc + DUR[i-1]))
  filters+="[$prev][v$i]xfade=transition=fade:duration=$XF:offset=$acc[x$i];"
  prev="x$i"
done

# end card over the last 3 s: logo (unchanged proportions) on the right half, then the two lines
logo_idx=$n
inputs+=(-loop 1 -t 60 -i refs/elleva-logo.png)
filters+="[$logo_idx:v]scale=1100:-1,format=rgba,fade=t=in:st=57.2:d=0.8:alpha=1[logo];"
filters+="[$prev][logo]overlay=x=W*0.72-w/2:y=H*0.18:enable='gte(t,57)'[withlogo];"
filters+="[withlogo]drawtext=fontfile=$HEADLINE_FONT:text='From Our Fields to Your Table':fontsize=128:fontcolor=$GOLD:"
filters+="x=w*0.72-tw/2:y=h*0.62:alpha='if(lt(t,57.8),0,min(1,(t-57.8)/0.6))',"
filters+="drawtext=fontfile=$CAPS_FONT:text='A JOURNEY OF PURITY, CARE & EXCELLENCE':fontsize=58:fontcolor=white:"
filters+="x=w*0.72-tw/2:y=h*0.74:alpha='if(lt(t,58.3),0,min(1,(t-58.3)/0.6))',"
filters+="fade=t=out:st=59.4:d=0.6[vout]"

audio=()
for a in audio/music.wav audio/music.mp3; do
  [[ -f $a ]] && { audio=(-i "$a"); break; }
done
map=(-map "[vout]")
if ((${#audio[@]})); then
  inputs+=("${audio[@]}")
  filters+=";[$((n+1)):a]atrim=0:60,afade=t=out:st=59:d=1[aout]"
  map+=(-map "[aout]" -c:a aac -b:a 320k)
fi

ffmpeg -y "${inputs[@]}" -filter_complex "$filters" "${map[@]}" \
  -t 60 -r 24 -c:v libx264 -preset slow -crf 16 -pix_fmt yuv420p -movflags +faststart \
  out/elleva-60s.mp4
echo "wrote out/elleva-60s.mp4"
