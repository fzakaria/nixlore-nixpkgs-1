From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt5.qtsvg. Qt introduced by sdl3 dependency.
Date: Tue, 13 May 2025 14:36:48 +0000
Message-ID: <400479.c2876786417@nixpkgs.nixlore.dev>
In-Reply-To: <400479@nixpkgs.nixlore.dev>
References: <400479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400479#issuecomment-2876786417
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@brianmcgillion](https://github.com/brianmcgillion) try building from staging-next

`nix build .#nixosConfigurations.nvidia-jetson-orin-agx-debug-from-x86_64.pkgs.qemu_kvm` 

Actually, this succeeds when the nixpkgs is pinned to [staging-next](https://github.com/NixOS/nixpkgs/commit/f13b927cebf320bda02136a7a8149bd80dbcd669). 

so some more patience on my side needed :)
