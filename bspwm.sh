#!/bin/bash
set -euo pipefail

# Update system
sudo apt update && sudo apt upgrade -y

# Display Server
sudo apt install -y xorg xorg-dev

# Base Packages
sudo apt install -y xbacklight xbindkeys xvkbd curl wget xdotool wmctrl zip unzip \
  gvfs-backends network-manager-gnome

# Build Tools
sudo apt install -y build-essential bison meson ninja-build clang cmake automake \
  autoconf autotools-dev autoconf-archive cmake-extras

# BSPWM & Utils
sudo apt install -y bspwm nemo sxhkd rofi-dev polybar suckless-tools terminator dunst \
  libnotify-bin libnotify-dev xdg-utils xdg-user-dirs

# Rebuild user dirs
xdg-user-dirs update

# Picom (build from source)
sudo apt install -y libconfig-dev libdbus-1-dev libegl-dev libev-dev libgl-dev \
  libepoxy-dev libpcre2-dev libpixman-1-dev libx11-xcb-dev libxcb1-dev \
  libxcb-composite0-dev libxcb-damage0-dev libxcb-glx0-dev libxcb-image0-dev \
  libxcb-present-dev libxcb-randr0-dev libxcb-render0-dev libxcb-render-util0-dev \
  libxcb-shape0-dev libxcb-util-dev libxcb-xfixes0-dev uthash-dev

git clone --depth=1 https://github.com/yshui/picom.git || { echo "Failed to clone picom"; exit 1; }
cd picom
meson setup --buildtype=release build
ninja -C build
sudo ninja -C build install
cd ..
rm -rf picom

# Config directories
mkdir -p ~/.config/{bspwm,sxhkd,dunst,dmenu,polybar}

# LightDM
sudo apt install -y lightdm lightdm-gtk-greeter lightdm-gtk-greeter-settings
sudo mkdir -p /etc/lightdm/lightdm.conf.d
sudo tee /etc/lightdm/lightdm.conf.d/50-bspwm.conf > /dev/null <<EOF
[Seat:*]
user-session=bspwm
autologin-user=$USER
EOF

sudo systemctl enable lightdm
sudo systemctl set-default graphical.target


