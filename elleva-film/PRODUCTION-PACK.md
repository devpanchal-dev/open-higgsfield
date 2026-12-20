# ELLEVA — "From Our Fields to Your Table"
## 60-second brand film · production pack for OpenHiggsfield

No model makes a 60-second 4K film from one prompt. Every video model in this
studio tops out at 10–30 s a clip, and most render below 4K. So the master prompt
is split into **14 shots** that follow your storyboard. Each shot gets its own
keyframe and its own clip, and the cut is assembled afterwards, with the real logo
and type added in the edit.

```
1. Keyframe   Flux 2 (image, 16:9, 4k)       → one still per shot, locks the look
2. Animate    Kling 3.0 4K (start + end)     → most shots
              Seedance 2.0 (4k, references)  → the shots that show the ELLEVA pouch
3. Assemble   assemble.sh (ffmpeg)           → trims, grade, crossfades, logo, end card, music
```

Reference files are in `refs/`: `elleva-logo.png` (official logo, transparent),
`storyboard.webp` and `journey-board.webp`.

> **Storyboard fix:** the board labels two panels "Shot 06". The second
> (00:37–00:41, "The Elleva Grain") is **Shot 10** in this pack.

---

## Global style block (paste at the end of every video prompt)

```
Photorealistic premium food commercial, shot on ARRI Alexa 35 with Cooke anamorphic
lenses, 24fps, shallow depth of field, natural motion blur, warm golden volumetric
light, rich natural shadows, subtle film grain. Colour palette: deep burgundy, royal
maroon, warm metallic gold, natural agricultural green, creamy ivory white. Smooth,
stable camera. Real rice-grain physics. No text, no captions, no watermark.
```

## Global negative prompt (where the model has a negative field, else append "Avoid: …")

```
cartoon, CGI look, plastic rice, artificial grains, distorted hands, extra fingers,
deformed faces, warped machinery, garbled text, misspelled words, random letters,
distorted logo, fake certification marks, quality seals, oversaturated colours,
flicker, jitter, shaky camera, low resolution, abrupt cuts
```

## Global settings

| Model | Settings |
|---|---|
| Flux 2 (keyframes) | Aspect `16:9`, Resolution `4k`. Reference: `storyboard.webp` (style), plus the logo on pouch shots |
| Kling 3.0 4K | Aspect `16:9`, duration per shot, Sound `off` (the music is added in the edit), cfgScale `0.6`, Multi-shots `off` |
| Seedance 2.0 | Aspect `16:9`, Resolution `4k`, duration per shot (min 4 s), Generate audio `off`, references: logo + chosen pouch keyframe |

Generate each clip **at least 1 s longer** than its slot (2 s for slow-motion
shots). The edit trims the best part and needs handles for the crossfades.

---

## Shot list

Times are the final cut. "Gen" is the length to generate.

### CHAPTER 1 · THE ORIGIN

**Shot 01 · Opening aerial · 00:00–00:03 · Gen 5 s · Kling 3.0 4K**
- Keyframe (Flux 2): `Aerial view of vast emerald basmati paddy fields in rural Punjab at sunrise, low sun on the horizon, soft morning mist lying between the rows, scattered trees and a small village, golden light, cinematic 16:9 frame.`
- Video: `Slow forward drone glide over lush green paddy fields at sunrise, mist drifting between the rows, the sun rising behind distant trees, light rays sweeping across the field. Gentle, majestic camera move.` + style block

**Shot 02 · The farmer · 00:03–00:05 · Gen 4 s · Kling 3.0 4K**
- Keyframe: `Indian farmer in a white kurta and saffron turban walking through waist-high green paddy at golden hour, hand brushing the tops of the plants, medium shot from the side, mist and backlight.`
- Video: `The farmer walks slowly through the paddy, his open palm brushing the rice plants, which sway naturally. Slow lateral tracking shot, backlit, warm rim light on his face and shoulders. Natural, realistic hands.` + style block

**Shot 03 · The crop · 00:05–00:08 · Gen 5 s · Kling 3.0 4K**
- Keyframe: `Extreme macro of mature golden basmati rice panicles heavy with grain, dew drops, green field softly blurred behind, sunrise backlight.`
- Video: `Extreme macro: golden rice panicles sway gently in a soft breeze, dew drops catching the light, shallow depth of field, slow push-in.` + style block

### CHAPTER 2 · THE HARVEST

**Shot 04 · The harvest · 00:08–00:11 · Gen 5 s · Kling 3.0 4K**
- Keyframe: `Red-and-white combine harvester cutting a golden basmati field at morning golden hour, dust and chaff glowing in the backlight, wide low angle.`
- Video: `The combine harvester moves steadily through the golden field toward the camera, chaff glowing in the sunlight. Slow low-angle tracking shot.` + style block

**Shot 05 · The grain · 00:11–00:16 · Gen 7 s · Kling 3.0 4K (the hero slow-mo)**
- Keyframe: `Close-up of weathered Indian farmer's hands lifting a handful of freshly harvested golden paddy from an open jute sack, grains spilling between the fingers, warm side light, field blurred behind.`
- Video: `Ultra-slow-motion: the farmer's hands lift the paddy and let the grains pour back into the jute sack, every individual grain visible as it falls and bounces. Macro, shallow focus, golden backlight. Anatomically correct hands with five fingers.` + style block

### CHAPTER 3 · THE JOURNEY

**Shot 06 · Farm to mill · 00:16–00:23 · Gen 8 s · Kling 3.0 4K**
- Keyframe: `Red tractor pulling a trailer stacked with jute sacks of paddy along a dusty Indian village road beside green fields, a modern white rice mill in the distance, warm morning light.`
- Video: `Smooth side tracking shot as the tractor and loaded trailer drive along the rural road toward the distant rice mill, dust lifting softly behind the wheels.` + style block
- Do **not** put the ELLEVA name on the mill wall in the generated clip. If you want it, add the logo to the building in the edit.

### CHAPTER 4 · THE TRANSFORMATION

**Shot 07 · Cleaning & sorting · 00:23–00:27 · Gen 5 s · Kling 3.0 4K**
- Keyframe: `Stainless-steel rice processing line in a clean modern mill, a stream of white rice pouring from a chute onto a moving conveyor, cool clean light with warm highlights.`
- Video: `Rice grains cascade from the steel chute onto the moving conveyor and flow forward. Slow dolly along the line, macro detail on the long grains.` + style block

**Shot 08 · Milling & processing · 00:27–00:33 · Gen 7 s · Kling 3.0 4K**
- Keyframe: `Wide symmetrical view of a spotless modern rice mill hall, rows of white milling machines, polished floor, soft industrial light, no people.`
- Video: `Slow, steady dolly forward down the central aisle between rows of white milling machines, subtle vibration and moving parts, clean and sophisticated.` + style block

### CHAPTER 5 · QUALITY & CARE

**Shot 09 · Quality check · 00:33–00:37 · Gen 5 s · Kling 3.0 4K**
- Keyframe: `Female lab technician in a white coat, hairnet and face mask examining a rice sample through a microscope in a bright clean quality lab, glass beakers and rice samples on the bench, soft lab light with a warm accent.`
- Video: `The technician adjusts the microscope focus, then tweezers pick up a single long rice grain from a petri dish and lift it toward the lens. Slow push-in, calm precise movement.` + style block
- Leave out any certificate, seal, badge or written claim.

**Shot 10 · The ELLEVA grain · 00:37–00:41 · Gen 6 s · Kling 3.0 4K**
- Keyframe: `Extreme macro of long, slender, translucent ivory basmati grains on a dark burgundy surface, golden rim light, floating dust particles.`
- Video: `Extreme macro: a few long basmati grains rotate slowly in mid-air in slow motion against a dark burgundy background, gold rim light tracing their edges.` + style block

### CHAPTER 6 · THE PACKAGING

**Shot 11 · Hygienic packaging · 00:41–00:47 · Gen 7 s · Seedance 2.0 4K**
- Make the pouch keyframe first, then reuse it in shots 11, 12 and 14 so the pack is the same every time.
- Pouch keyframe (Flux 2, references `elleva-logo.png` + the pouch in `storyboard.webp`): `Premium basmati rice stand-up pouch in deep burgundy with metallic gold ornamental border and gold handle, the ELLEVA logo (orange leaf mark above white wordmark) centred at the top, ivory "Premium Basmati Rice" line below, studio product shot on dark burgundy.` Generate 4, keep the one whose logo is cleanest.
- Video (start frame: a packaging-line keyframe; references: logo + pouch keyframe): `Clean automated packaging line: burgundy-and-gold rice pouches move along a stainless conveyor, a filling machine pours white rice into a pouch and a heat sealer closes it. Slow tracking shot, clean industrial light with warm gold highlights.` + style block

**Shot 12 · The transformation · 00:47–00:53 · Gen 7 s · Seedance 2.0 4K**
- Start frame: the chosen pouch keyframe.
- Video: `The burgundy-and-gold rice pouch turns slowly on a dark burgundy background, golden light sweeping across its metallic border, raw basmati grains falling in slow motion around it, subtle gold particles.` + style block
- Logo text often wobbles while the pack rotates. Keep the turn under 30°, or plan to track the real logo over the pack in the edit.

### CHAPTER 7 · THE FINAL EXPERIENCE

**Shot 13 · On your table · 00:53–00:57 · Gen 6 s · Kling 3.0 4K (start + end frame)**
- Start keyframe: `Raw long basmati grains falling in slow motion against a dark burgundy background, golden rim light.`
- End keyframe: `Ornate brass bowl heaped with perfectly cooked long fluffy basmati rice garnished with a coriander sprig, steam rising, dark burgundy background, golden rim light, premium food photography.`
- Video: `The falling raw grains transform seamlessly into a bowl of steaming, fluffy cooked basmati. Steam curls upward, slow push-in, golden rim light, floating particles.` + style block

**Shot 14 · Brand reveal · 00:57–01:00 · Gen 5 s · Seedance 2.0 4K**
- Start frame: a hero keyframe from Flux 2 (`ELLEVA pouch standing left of a brass bowl of cooked basmati, golden rice stalks in front, deep burgundy velvet backdrop, steam, gold light`, reference the pouch keyframe). Leave the right half of the frame empty and dark for the logo.
- Video: `Slow dolly-in on the pouch and steaming rice bowl, steam rising, gentle golden light bloom, the right side of the frame stays dark and empty.` + style block
- **No generated logo or type here.** The edit adds the real logo and the end-card lines.

---

## Final brand screen (built in the edit, not generated)

```
[elleva-logo.png, unchanged, gold-to-white reveal]
FROM OUR FIELDS TO YOUR TABLE
A JOURNEY OF PURITY, CARE & EXCELLENCE
```

Type to match the boards: a high-contrast italic serif for the headline (Playfair
Display Italic or Cormorant Garamond Italic) and widely letter-spaced caps for the
line beneath (Montserrat or Cinzel, tracking around +400). Gold `#D9A441` on
burgundy `#3A0A12`.

## Sound design (made outside the video models)

Leave model audio off so nothing is out of sync with the cut. Build one stem:

| Time | Layer |
|---|---|
| 00:00–00:11 | Dawn birds, soft wind through paddy, solo bansuri/sarangi motif over warm strings |
| 00:11–00:16 | Close grain-fall foley (dry rice poured over a microphone), music drops away |
| 00:16–00:23 | Tractor engine low in the mix, a rhythmic tabla pulse enters |
| 00:23–00:41 | Clean machine hum, conveyor rhythm locked to the pulse, strings building |
| 00:41–00:53 | Sealer "click" accents, orchestral swell |
| 00:53–01:00 | Rice hiss into steam, final orchestral hit and a soft gold shimmer on the logo |

Use original or properly licensed music. Don't brief a composer with "make it
sound like [existing ad]".

## Delivery

- Most clips come out at 1080p–4K. Upscale anything under 4K in Topaz Video AI
  (or similar) **before** grading, then conform to 3840×2160, 24 fps.
- Run `assemble.sh` for a rough cut with logo, end card and music. Do the final
  grade (burgundy shadows, gold highlights, natural greens) in DaVinci Resolve.
- Check before export: hands in shots 02, 05, 09; no stray text on machines,
  trucks or walls; the logo on the pouch in 11, 12, 14 against `elleva-logo.png`.
