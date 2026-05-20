#!/bin/bash
# ============================================================
# generate_noise.sh
# Generates white, pink, and brown noise MP3 files for Navidrome
#
# Usage:
#   bash generate_noise.sh [hours] [output_dir]
#
# Defaults:
#   hours       = 8
#   output_dir  = ~/Music/Noise
#
# Requirements: sox, libsox-fmt-mp3
#   sudo apt install sox libsox-fmt-mp3
# ============================================================

set -e

HOURS="${1:-8}"
OUTPUT_DIR="${2:-$HOME/Music/Noise}"
DURATION=$(( HOURS * 3600 ))
BITRATE=128
SAMPLERATE=44100

# ── Colors for output ────────────────────────────────────────
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo ""
echo "=============================================="
echo " Noise File Generator for Navidrome"
echo "=============================================="
echo " Duration : ${HOURS} hour(s)"
echo " Bitrate  : ${BITRATE}kbps MP3"
echo " Output   : ${OUTPUT_DIR}"
echo "=============================================="
echo ""

# ── Check for sox ─────────────────────────────────────────────
if ! command -v sox &>/dev/null; then
    echo -e "${RED}Error: sox is not installed.${NC}"
    echo "Install it with:"
    echo "  sudo apt install sox libsox-fmt-mp3"
    exit 1
fi

if ! sox --version 2>&1 | grep -q "mp3\|MP3"; then
    # Check if MP3 support is available by testing a quick encode
    if ! sox -n /tmp/test_mp3_$$.mp3 synth 1 whitenoise &>/dev/null 2>&1; then
        echo -e "${RED}Error: sox MP3 support missing.${NC}"
        echo "Install it with:"
        echo "  sudo apt install libsox-fmt-mp3"
        rm -f /tmp/test_mp3_$$.mp3
        exit 1
    fi
    rm -f /tmp/test_mp3_$$.mp3
fi

# ── Create output directory ───────────────────────────────────
mkdir -p "$OUTPUT_DIR"

# ── Estimated file size notice ────────────────────────────────
EST_MB=$(( BITRATE * 125 * DURATION / 1000000 ))
echo -e "${YELLOW}Estimated size per file: ~${EST_MB} MB${NC}"
echo -e "${YELLOW}Total for all 3 files:   ~$(( EST_MB * 3 )) MB${NC}"
echo ""
echo "This will take several minutes — sox generates in real time."
echo ""

# ── Generate function ─────────────────────────────────────────
generate_noise() {
    local noise_type="$1"   # whitenoise | pinknoise | brownnoise
    local label="$2"        # White | Pink | Brown
    local filename="$3"     # output filename (no extension)
    local output="${OUTPUT_DIR}/${filename}.mp3"

    echo -e "${GREEN}Generating ${label} Noise (${HOURS}h)...${NC}"
    echo "  → ${output}"

    sox -n \
        --comment "" \
        -r ${SAMPLERATE} \
        -c 2 \
        -C ${BITRATE} \
        "${output}" \
        synth ${DURATION} ${noise_type} vol 0.7

    local size
    size=$(du -h "${output}" | cut -f1)
    echo -e "  ✓ Done — ${size}"
    echo ""
}

# ── Generate all three ────────────────────────────────────────
generate_noise "whitenoise"  "White"  "White Noise (${HOURS}h)"
generate_noise "pinknoise"   "Pink"   "Pink Noise (${HOURS}h)"
generate_noise "brownnoise"  "Brown"  "Brown Noise (${HOURS}h)"

# ── Summary ───────────────────────────────────────────────────
echo "=============================================="
echo -e "${GREEN} All done! Files saved to:${NC}"
echo " ${OUTPUT_DIR}"
echo ""
ls -lh "${OUTPUT_DIR}"/*.mp3
echo ""
echo "Next steps:"
echo "  1. Copy the files to your Pi's Navidrome music folder"
echo "  2. Trigger a library rescan in Navidrome"
echo "  3. To loop, set your player (Substreamer/Amperfy) to repeat"
echo "=============================================="
