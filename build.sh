#!/bin/sh
set -e
lb config --distribution trixie --archive-areas "main contrib non-free non-free-firmware" --debian-installer live
mkdir -p config/package-lists
printf "kde-plasma-desktop sddm calamares firefox-esr\n" > config/package-lists/basalt.list.chroot
sudo lb build
