#!/bin/sh
set -e
if [ ! -e /usr/bin/chromium.ubuntu-orig ]; then mv /usr/bin/chromium /usr/bin/chromium.ubuntu-orig; fi
printf '#!/bin/sh\nGPU_CHROME_BIN=/usr/bin/chromium-browser exec /data/cache/bin/gpu-chrome "$@"\n' > /usr/bin/chromium
chmod 755 /usr/bin/chromium
if [ ! -e /usr/lib/chromium/chromium.elf ]; then
  if [ -e /usr/lib/chromium/chromium.real.orig ]; then mv /usr/lib/chromium/chromium.real.orig /usr/lib/chromium/chromium.elf; else mv /usr/lib/chromium/chromium.real /usr/lib/chromium/chromium.elf; fi
fi
printf '#!/bin/sh\nGPU_CHROME_BIN=/usr/lib/chromium/chromium.elf exec /data/cache/bin/gpu-chrome "$@"\n' > /usr/lib/chromium/chromium.real
printf '#!/bin/sh\nGPU_CHROME_BIN=/usr/lib/chromium/chromium.elf exec /data/cache/bin/gpu-chrome "$@"\n' > /usr/lib/chromium/chromium.real.orig
chmod 755 /usr/lib/chromium/chromium.real /usr/lib/chromium/chromium.real.orig
