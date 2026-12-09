#!/usr/bin/env bash
set -euo pipefail

command -v flutter >/dev/null 2>&1 || {
  echo "Flutter stable is required. Install Flutter and run: flutter doctor"
  exit 1
}

if [ ! -d android ]; then
  flutter create --platforms=android --org com.desigram .
fi

flutter pub get
flutter analyze
flutter build apk --release \
  --dart-define=APPWRITE_ENDPOINT="${APPWRITE_ENDPOINT:-https://fra.cloud.appwrite.io/v1}" \
  --dart-define=APPWRITE_PROJECT_ID="${APPWRITE_PROJECT_ID:-6b0d56180010c4b7ac87}" \
  --dart-define=APPWRITE_DATABASE_ID="${APPWRITE_DATABASE_ID:-6b0d61420016465}" \
  --dart-define=POSTS_COLLECTION_ID="${POSTS_COLLECTION_ID:-posts}" \
  --dart-define=PROFILES_COLLECTION_ID="${PROFILES_COLLECTION_ID:-profiles}" \
  --dart-define=AI_FUNCTION_ID="${AI_FUNCTION_ID:-ai-proxy}"

echo "APK: build/app/outputs/flutter-apk/app-release.apk"
