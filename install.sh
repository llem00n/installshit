#!/bin/bash

# Hyprland Essential Packages Installation Script
# This script installs essential packages for a Hyprland setup

set -e

echo "🚀 Installing Essential Packages for Hyprland Setup"
echo "=================================================="

# Update system first
echo "📦 Updating system packages..."
sudo pacman -Syu --noconfirm

# Install yay if not present
if ! command -v yay &>/dev/null; then
  echo "📦 Installing yay..."
  git clone https://aur.archlinux.org/yay.git
  cd yay
  makepkg -si --noconfirm
  cd ..
  rm -rf yay
fi

# Core system essentials
echo "🔧 Installing core system essentials..."
sudo pacman -S --noconfirm \
  base base-devel linux linux-headers linux-firmware \
  amd-ucode grub efibootmgr networkmanager openssh sudo \
  man-db pacman-contrib sof-firmware

# Hyprland and Wayland essentials
echo "🪟 Installing Hyprland and Wayland essentials..."
sudo pacman -S --noconfirm \
  hyprland waybar wofi swaylock wl-clipboard \
  xdg-desktop-portal-gtk pipewire pipewire-alsa \
  pipewire-jack pipewire-pulse wireplumber

# Development essentials
echo "💻 Installing development tools..."
sudo pacman -S --noconfirm \
  git github-cli neovim nodejs

# Graphics and gaming
echo "🎮 Installing graphics and gaming packages..."
sudo pacman -S --noconfirm \
  mesa vulkan-radeon steam wine winetricks

# Essential applications
echo "📱 Installing essential applications..."
sudo pacman -S --noconfirm \
  obsidian qbittorrent \
  obs-studio gimp krita

# System utilities
echo "🛠️ Installing system utilities..."
sudo pacman -S --noconfirm \
  bat bottom fastfetch fzf tmux ncdu smem wget \
  btrfs-progs snapper

# Terminal and shell
echo "🐚 Installing terminal and shell enhancements..."
sudo pacman -S --noconfirm \
  zsh kitty

# Install AUR packages
echo "📦 Installing AUR packages..."
yay -S --noconfirm \
  git-credential-manager-bin \
  pnpm dotnet-sdk nvidia-open nvidia-prime nvidia-prime-rtd3pm \
  nvidia-settings nvidia-utils proton-ge-custom-bin

echo ""
echo "✅ Installation completed!"
echo ""
echo "📋 Next steps:"
echo "1. Configure Hyprland: ~/.config/hypr/hyprland.conf"
echo "2. Configure Waybar: ~/.config/waybar/"
echo "3. Set up your shell: chsh -s /bin/zsh"
echo "4. Configure your terminal and applications"
echo ""
echo "🎉 Your Hyprland setup is ready!"

