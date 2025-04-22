From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: update to qt6
Date: Tue, 22 Apr 2025 11:21:23 +0000
Message-ID: <399668.c2821008661@nixpkgs.nixlore.dev>
In-Reply-To: <399668@nixpkgs.nixlore.dev>
References: <399668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399668#issuecomment-2821008661
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building the ISO with `nix-build nixos/release-combined.nix -A nixos.iso_graphical.x86_64-linux` and then testing it with `qemu-system-x86_64 -cdrom result/iso/nixos-graphical-25.05pre56789.gfedcba-x86_64-linux.iso -m 2048 -smp 4`. The installer loads but cannot start because the module `partition@partition` cannot be loaded - presumably because my virtual machine has no disks.
