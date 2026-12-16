#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIST_DIR="$ROOT_DIR/dist"

rm -rf "$DIST_DIR"
mkdir -p "$DIST_DIR"
touch "$DIST_DIR/.nojekyll"

if [[ ! -d "$ROOT_DIR/apps/home" ]]; then
  echo "Error: apps/home directory not found" >&2
  exit 1
fi

cp -R "$ROOT_DIR/apps/home/." "$DIST_DIR/"

for app_dir in "$ROOT_DIR"/apps/*/; do
  [[ -d "$app_dir" ]] || continue
  app_name="$(basename "$app_dir")"
  if [[ "$app_name" == "home" ]]; then
    continue
  fi
  if [[ "$app_name" == "guided-home-fitness" || "$app_name" == "app-data" ]]; then
    echo "Error: '$app_name' is a reserved GitHub Pages mount and cannot be built under apps/" >&2
    exit 1
  fi

  mkdir -p "$DIST_DIR/$app_name"
  if [[ -f "$app_dir/package.json" ]]; then
    echo "Building Vite/Node app: $app_name"
    (
      cd "$app_dir"
      npm ci
      VITE_BASE_PATH="/$app_name/" npm run build
    )
    cp -R "$app_dir/dist/." "$DIST_DIR/$app_name/"
  else
    echo "Copying static app: $app_name"
    cp -R "$app_dir/." "$DIST_DIR/$app_name/"
  fi
done

echo "Built dist/ successfully:"
find "$DIST_DIR" -maxdepth 2 | sort
