#!/usr/bin/env bash
set -euo pipefail

echo "🧹 Removing Composer deps, Laravel caches, and frontend build artifacts..."
rm -rf vendor bootstrap/cache/*.php public/hot public/build public/mix-manifest.json node_modules .phpunit.result.cache

echo "🧾 Clearing Laravel file/view/cache artifacts (keeping .gitignore)..."
find storage/framework/cache/data storage/framework/sessions storage/framework/views -mindepth 1 ! -name '.gitignore' -exec rm -rf {} + 2>/dev/null || true

echo "✅ Done. Kept composer.json, composer.lock, artisan, .env, config/, routes/, app/, and source files."
