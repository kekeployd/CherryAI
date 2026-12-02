#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

echo "================================"
echo "      Cherry AI Installer"
echo "      Powered by kekeployd"
echo "================================"

python -m pip install -r requirements.txt

umask 077

if [ ! -f config.json ]; then
    cp config.example.json config.json
fi

if [ ! -f group_config.json ]; then
    cp group_config.example.json group_config.json
fi

echo ""
echo "Installation complete!"
echo ""
echo "Configure config.json and group_config.json."
echo "Check owner, group and channel IDs in bot.py."
echo "Start: python bot.py"
