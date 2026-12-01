#!/usr/bin/env bash
# Run app di environment DEV (server api-dev.ayocuci.id).
# Semua dart-define diambil dari dart_defines/dev.json — anti lupa/ketinggalan.
# Contoh: ./scripts/run_dev.sh -d CPH2239
#         ./scripts/run_dev.sh -d CPH2239 --release
set -e
cd "$(dirname "$0")/.."
set -a
source .env
set +a
exec flutter run --flavor dev \
  --dart-define=APP_ENV=development \
  --dart-define=APP_IS_ANDROID=true \
  --dart-define=API_BASE_URL="$DEV_API_BASE_URL" \
  --dart-define=API_PLAIN_URL="$DEV_API_PLAIN_URL" \
  --dart-define=WS_BASE_URL="$DEV_WS_BASE_URL" \
  --dart-define=GOOGLE_CLIENT_ID="$GOOGLE_CLIENT_ID" "$@"
