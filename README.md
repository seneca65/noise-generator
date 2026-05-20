# noise-generator

A simple bash script that generates **white, pink, and brown noise** MP3 files for use with [Navidrome](https://www.navidrome.org/) or any local music player.

No internet connection required — audio is synthesized locally using `sox`.

---

## Why?

Dedicated white noise internet radio streams with direct MP3/AAC URLs are rare. This script generates high-quality noise files locally that you can drop into your Navidrome music library and loop indefinitely.

---

## Noise Types

| Type | Description | Good For |
|------|-------------|----------|
| **White Noise** | Equal energy across all frequencies — classic "TV static" hiss | Blocking sudden sounds |
| **Pink Noise** | Rolled-off highs, sounds like steady rain or a fan | General sleep, easy on the ears |
| **Brown Noise** | Deep rumbling, like strong wind or a distant waterfall | Deep sleep, focus, ADHD |

---

## Requirements

Install `sox` with MP3 support:

```bash
# Debian / Ubuntu / Raspberry Pi OS / Linux Mint
sudo apt install sox libsox-fmt-mp3
```

---

## Usage

```bash
# Clone the repo
git clone https://github.com/seneca65/noise-generator.git
cd noise-generator

# Make the script executable
chmod +x generate_noise.sh

# Run with defaults (8 hours, output to ~/Music/Noise)
bash generate_noise.sh

# Specify duration and output directory
bash generate_noise.sh 8 /path/to/your/music/Noise

# Generate just 1 hour (good for testing)
bash generate_noise.sh 1
```

---

## Output

The script generates three MP3 files at 128kbps / 44100Hz stereo:

```
~/Music/Noise/
├── White Noise (8h).mp3   (~440 MB)
├── Pink Noise (8h).mp3    (~440 MB)
└── Brown Noise (8h).mp3   (~440 MB)
```

---

## Performance Notes

- **Generate on a desktop/laptop**, not on a Raspberry Pi. Sox synthesizes in real time, so 8 hours of audio takes roughly 8 hours on a Pi but significantly less on an x86 machine.
- Once generated, copy the files to your Pi over your LAN:

```bash
scp ~/Music/Noise/*.mp3 user@192.168.1.x:/path/to/navidrome/music/Noise/
```

- Trigger a library rescan in Navidrome and the files will appear.
- Set your player (Substreamer, Amperfy, etc.) to **repeat** the track to loop indefinitely.

---

## Tagging

If Navidrome shows `[Unknown Album]`, use `kid3` to add tags:

```bash
sudo apt install kid3
kid3 ~/Music/Noise/
```

Suggested tags:
- **Artist:** Sleep Sounds
- **Album:** Noise
- **Genre:** Ambient

---

## License

MIT
