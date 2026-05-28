#!/bin/bash
set -e

echo "=== Updating system ==="
sudo apt update && sudo apt upgrade -y

echo "=== Installing essentials ==="
sudo apt install -y curl wget git vim ufw htop

echo "=== Setting up firewall ==="
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow ssh
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw --force enable

echo "=== Firewall status ==="
sudo ufw status verbose

echo "Initial VPS setup complete."
