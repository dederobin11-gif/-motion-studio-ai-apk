#!/usr/bin/env sh
set -eu

DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
APP_HOME="$DIR"
CLASSPATH="$APP_HOME/gradle/wrapper/gradle-wrapper.jar"

if [ ! -f "$CLASSPATH" ]; then
  WRAPPER_URL="https://repo.gradle.org/gradle/distributions/gradle-8.7-wrapper.jar"
  mkdir -p "$APP_HOME/gradle/wrapper"
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$WRAPPER_URL" -o "$CLASSPATH"
  elif command -v wget >/dev/null 2>&1; then
    wget -q "$WRAPPER_URL" -O "$CLASSPATH"
  else
    echo "ERROR: curl atau wget tidak tersedia untuk mengunduh gradle-wrapper.jar" >&2
    exit 1
  fi
fi

exec java "-Xmx3072m" -classpath "$CLASSPATH" org.gradle.wrapper.GradleWrapperMain "$@"
