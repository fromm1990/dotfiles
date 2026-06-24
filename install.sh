#!/bin/bash
FONT_DIR=~/.local/share/fonts
mkdir -p $FONT_DIR

# Check if MesloLGS Nerd Font is already installed
if [ -f $FONT_DIR/MesloLGSNerdFont-Regular.ttf ]; then
    echo "MesloLGS Nerd Font is already installed."
else
    echo "Downloading and installing MesloLGS Nerd Font..."
    curl -L https://github.com/ryanoasis/nerd-fonts/releases/download/v3.4.0/Meslo.zip -o /tmp/Meslo.zip \
        && unzip /tmp/Meslo.zip -d $FONT_DIR \
        && rm /tmp/Meslo.zip
    
    echo "Updating font cache..."
    fc-cache -f
fi

# Ensure that starship is installed
if [ -f /usr/local/bin/starship ]; then
    echo "Starship is already installed."
else
    echo "Installing starship..."
    curl -sS https://starship.rs/install.sh | sh
fi

# Ensure that fastfetch is installed
if [ -f /usr/bin/fastfetch ]; then
    echo "Fastfetch is already installed."
else
    echo "Installing fastfetch..."
    sudo dnf install fastfetch
fi

# Ensrue that GNU Stow is installed
if [ -f /usr/bin/stow ]; then
    echo "GNU Stow is already installed."
else
    echo "Installing GNU Stow..."
    sudo dnf install stow
fi

echo "Running stow to create symlinks"
stow bash -t ~/
stow config/ -t ~/