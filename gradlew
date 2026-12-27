#!/usr/bin/env sh
set -eu

DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
GRADLE_VERSION="8.7"
GRADLE_ZIP_URL="https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip"
CACHE_ROOT="${GRADLE_USER_HOME:-$HOME/.gradle}"
DIST_DIR="$CACHE_ROOT/custom-dists/gradle-${GRADLE_VERSION}"
GRADLE_BIN="$DIST_DIR/gradle-${GRADLE_VERSION}/bin/gradle"

if [ ! -x "$GRADLE_BIN" ]; then
  mkdir -p "$DIST_DIR"
  TMP_ZIP="$DIST_DIR/gradle.zip"
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$GRADLE_ZIP_URL" -o "$TMP_ZIP"
  elif command -v wget >/dev/null 2>&1; then
    wget -q "$GRADLE_ZIP_URL" -O "$TMP_ZIP"
  else
    echo "ERROR: curl atau wget tidak tersedia." >&2
    exit 1
  fi
  unzip -q "$TMP_ZIP" -d "$DIST_DIR"
  rm -f "$TMP_ZIP"
  chmod +x "$GRADLE_BIN"
fi

exec "$GRADLE_BIN" "$@"
