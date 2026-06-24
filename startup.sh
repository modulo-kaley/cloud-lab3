#!/bin/bash
# CPSY 300 Lab 3 - Subtask 3.2
# Startup script for VM Scale Set instances.
# Runs automatically when each instance boots: installs Docker,
# pulls the uber-app image from Docker Hub, and starts the container.

set -e  # exit immediately if any command fails

# Update package list and install Docker.
apt-get update -y
apt-get install -y docker.io

# Make sure Docker starts now and on every future boot.
systemctl enable --now docker

# Pull the image from Docker Hub.
docker pull modulokaley/uber-app

# Run the container, binding container port 5000 to host port 5000.
# --restart unless-stopped means it auto-restarts if the container
# crashes or the VM reboots.
docker run -d --restart unless-stopped -p 5000:5000 modulokaley/uber-app
