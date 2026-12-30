#!/bin/zsh

# Exit immediately if a command exits with a non-zero status
set -euo pipefail

# --- CONFIGURATION ---
SOURCE_DIR="/Volumes/Thunderbolt5/RADINUS/"
# Note: Verify whether your pCloud mounts at ~/pCloud Drive/ or /Volumes/pCloud Drive/
DEST_DIR="/Volumes/ECPuIE0pCn5H/RADINUS/"

# --- SAFETY CHECKS ---
# 1. Verify pCloud Drive is mounted before running --delete
if [[ ! -d "$HOME/pCloud Drive" && ! -d "/Volumes/pCloud Drive" ]]; then
  echo "Error: pCloud Drive does not appear to be mounted. Aborting to prevent accidental deletion."
  exit 1
fi

# 2. Verify source directory exists and is not empty
if [[ ! -d "$SOURCE_DIR" || -z "$(ls -A "$SOURCE_DIR")" ]]; then
  echo "Error: Source directory does not exist or is empty. Aborting."
  exit 1
fi

# Ensure destination folder exists
mkdir -p "$DEST_DIR"

# --- DRY RUN OPTION ---
# Pass --dry-run (or -n) when calling the script to preview changes safely
DRY_RUN=""
if [[ "${1:-}" == "--dry-run" || "${1:-}" == "-n" ]]; then
  DRY_RUN="-n"
  echo "=== DRY RUN MODE: No files will be modified or deleted ==="
fi

# --- EXECUTE RSYNC ---
echo "Mirroring $SOURCE_DIR -> $DEST_DIR ..."

rsync -rtv $DRY_RUN \
  --modify-window=2 \
  --delete \
  --delete-excluded \
  --exclude='.DS_Store' \
  --exclude='.fseventsd/' \
  --exclude='.Spotlight-V100/' \
  --exclude='.DocumentRevisions-V100/' \
  --exclude='._*' \
  "$SOURCE_DIR" "$DEST_DIR"

echo "Mirror complete."
