#!/usr/bin/env bash
# Autotrader Search API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/autotrader/search" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode 'query=https://www.autotrader.co.uk/car-search?postcode=SW1A1AA&make=Ford'
