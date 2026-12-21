#!/bin/bash
# Install the tools needed to build and run the kernel
set -e
sudo apt update
sudo apt install -y build-essential gcc-multilib grub-pc-bin grub-common xorriso mtools qemu-system-x86 git