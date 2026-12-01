#!/usr/bin/env bash

set -euo pipefail

PROJECT_PATH="${1:-}"

echo "Received project path: $PROJECT_PATH"

if [[ -z "$PROJECT_PATH" ]]; then
    echo "ERROR: Project path was not provided"
    exit 1
fi

if [[ ! -f "$PROJECT_PATH" ]]; then
    echo "ERROR: Project file does not exist: $PROJECT_PATH"
    exit 1
fi

echo "Project file exists."

if [[ ! -s "README.md" ]]; then
    echo "ERROR: README.md does not exist or is empty"
    exit 1
fi

echo "Repository check passed."
echo "Project: $PROJECT_PATH"
echo "README.md is present and not empty."
