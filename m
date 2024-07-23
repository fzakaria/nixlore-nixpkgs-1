From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Nvidia legacy_390 generic.nix:237 is marked as broken, refusing to evaluate.
Date: Tue, 23 Jul 2024 16:16:43 +0000
Message-ID: <329082.c2245672492@nixpkgs.nixlore.dev>
In-Reply-To: <329082@nixpkgs.nixlore.dev>
References: <329082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329082#issuecomment-2245672492
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Custom error with reason could be better, but it is only marked broken for kernel `6.2` and later, because it's officially out of support by nvidia.
You can still use it with `6.1` kernel.

https://github.com/NixOS/nixpkgs/blob/f11a6a01cb5e2ceaa40bdc28d492bd2fd8b2a847/pkgs/os-specific/linux/nvidia-x11/default.nix#L131-L138

Some comments about reasons on commit that marked it broken:
https://github.com/NixOS/nixpkgs/commit/0b14e79f1ca4b1722d222d8a089f5ee961be1a91
