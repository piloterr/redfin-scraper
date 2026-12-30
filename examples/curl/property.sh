#!/usr/bin/env bash
# Redfin Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/redfin/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode 'query=https://www.redfin.com/WA/Seattle/3627-Gilman-Ave-W-98199/home/45464378?region_id=16163&region_type=6'
