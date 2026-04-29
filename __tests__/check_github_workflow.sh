#!/usr/bin/env bash

# Exit immediately if any command fails
set -e

# Check if 'act' command exists in PATH
if ! command -v act >/dev/null 2>&1; then
  echo "ERROR: 'act' is not installed. Please install it first."
  exit 1
fi

echo "✅ 'act' is installed: $(act --version)"

# Check if .github/workflows directory exists
if [ ! -d ".github/workflows" ]; then
  echo "ERROR: .github/workflows directory not found."
  exit 1
fi

# Run 'act' with pull_request event
echo "👉 Running 'act' for push..."

if act push; then
  echo "✅ 'act' executed successfully for push."
else
  echo "❌ 'act' execution failed for push."
  exit 1
fi

echo "🎉 All checks passed!"
