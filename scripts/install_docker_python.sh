#!/bin/bash
set -e

echo "=== Installing Docker ==="
curl -fsSL https://get.docker.com -o get-docker.sh

sudo sh get-docker.sh

rm get-docker.sh

sudo usermod -aG docker $USER

echo "=== Installing Python3 and pip ==="
sudo apt install -y python3 python3-pip python3-venv

echo "=== Verifying installations ==="
docker --version
python3 --version
pip3 --version

echo "Docker and Python installed."
echo "Log out and back in for Docker group changes to take effect."
