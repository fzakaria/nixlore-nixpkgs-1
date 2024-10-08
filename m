From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub segfault on x86-64 host when installing EFI for aarch64 target
Date: Tue, 08 Oct 2024 22:21:22 +0000
Message-ID: <346487.c2400920974@nixpkgs.nixlore.dev>
In-Reply-To: <346487@nixpkgs.nixlore.dev>
References: <346487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346487#issuecomment-2400920974
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replicated on NixOS after https://github.com/NixOS/nixpkgs/issues/346504

```
# NIXOS_INSTALL_BOOTLOADER=1 ./result/bin/switch-to-configuration boot
updating GRUB 2 menu...
installing the GRUB 2 boot loader into /boot/efi...
Installing for arm64-efi platform.
qemu: uncaught target signal 11 (Segmentation fault) - core dumped
/nix/store/45ivfj6b8zn64imilvvfg8s52kvc0afq-install-grub.pl: installation of GRUB EFI into /boot/efi failed:
 No such file or directory
Failed to install bootloader
```
