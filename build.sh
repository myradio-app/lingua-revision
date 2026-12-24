#!/bin/sh
set -eu
mkdir -p dist
if ! curl -fsS --max-time 10 https://lingua-profiles.lingua-stochos.workers.dev/v1/revision -o dist/revision.json; then
  printf '{"rev":"build-%s","at":%s}' "$(date -u +%s)" "$(date -u +%s)" > dist/revision.json
fi
printf '%s' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" > dist/build.txt
printf '/*\n  Access-Control-Allow-Origin: *\n  Cache-Control: no-store\n' > dist/_headers
cat dist/revision.json
