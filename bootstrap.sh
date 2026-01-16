#!/bin/bash
# bootstrap.sh — your personal dev bootstrap

set -e

DEV_USER="dev"

echo "Starting personal dev bootstrap..."

# Create dev user if it doesn't exist
if ! id "$DEV_USER" &>/dev/null; then
    echo "Creating user $DEV_USER..."
    adduser --disabled-password --gecos "" "$DEV_USER"
    usermod -aG sudo "$DEV_USER"
fi

# Move SSH keys
DEV_HOME=$(eval echo "~dev")
mkdir -p "$DEV_HOME/.ssh"
chmod 700 "$DEV_HOME/.ssh"

cp /root/.ssh/authorized_keys "$DEV_HOME/.ssh/authorized_keys"
chmod 600 "$DEV_HOME/.ssh/authorized_keys"
chown -R dev:dev "$DEV_HOME/.ssh"

# Update & upgrade system
apt update && apt -y upgrade

echo "✅ Bootstrap complete! You can now SSH as $DEV_USER"
