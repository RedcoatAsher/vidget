#!/bin/bash
# Regenerates Assets/Vidget.icns from Assets/icon-1024.png (itself rendered from icon.svg).
set -euo pipefail
cd "$(dirname "$0")"
rm -rf Vidget.iconset && mkdir Vidget.iconset
for s in 16 32 128 256 512; do
  sips -z $s $s icon-1024.png --out Vidget.iconset/icon_${s}x${s}.png >/dev/null
  d=$((s*2)); sips -z $d $d icon-1024.png --out Vidget.iconset/icon_${s}x${s}@2x.png >/dev/null
done
iconutil -c icns Vidget.iconset -o Vidget.icns
rm -rf Vidget.iconset
echo "✓ Assets/Vidget.icns"
