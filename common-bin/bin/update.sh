#!/bin/sh

set -e
set -u
set -x

sudo date

nix-collect-garbage --delete-old
sudo nix-collect-garbage --delete-older-than 14d

sudo nix-channel --update
nixos-rebuild dry-build --sudo
echo "Hit enter to confirm, or ctrl-c to abort"
read a
nixos-rebuild switch --sudo

nix-store --optimise

cp -r /etc/nixos ~/Documents/
