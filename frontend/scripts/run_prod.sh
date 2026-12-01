#!/usr/bin/env bash
# Run app di environment PROD (server api.ayocuci.id).
# Semua dart-define diambil dari dart_defines/prod.json.
# Contoh: ./scripts/run_prod.sh -d CPH2239 --release
set -e
cd "$(dirname "$0")/.."
set -a
source .env
set +a
exec flutter run --flavor prod \
  --dart-define=APP_ENV=production \
  --dart-define=APP_IS_ANDROID=true \
  --dart-define=API_BASE_URL="$PROD_API_BASE_URL" \
  --dart-define=API_PLAIN_URL="$PROD_API_PLAIN_URL" \
  --dart-define=WS_BASE_URL="$PROD_WS_BASE_URL" \
  --dart-define=GOOGLE_CLIENT_ID="$GOOGLE_CLIENT_ID" "$@"
