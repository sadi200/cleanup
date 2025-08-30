#!/bin/bash
# VPS Cleanup Script - Safe System Cleaner
# Usage: bash cleanup.sh

echo "🧹 Starting cleanup..."

# 1. Clean APT cache & unused packages
echo "👉 Cleaning apt cache and unused packages..."
sudo apt-get clean -y
sudo apt-get autoremove -y
sudo apt-get autoclean -y

# 2. Vacuum system logs (keep 7 days)
echo "👉 Cleaning system logs (keeping 7 days)..."
sudo journalctl --vacuum-time=7d

# 3. Clear user cache
echo "👉 Clearing user cache..."
rm -rf ~/.cache/*

# 4. Clear pip cache (if exists)
echo "👉 Clearing pip cache..."
rm -rf ~/.cache/pip

# 5. Clean Docker (if installed)
if command -v docker &> /dev/null
then
    echo "👉 Cleaning Docker unused images, containers, and volumes..."
    docker system prune -af --volumes
fi

# 6. Show disk usage after cleanup
echo "✅ Cleanup done! Current disk usage:"
df -h | grep -E '^Filesystem|/dev/root'
