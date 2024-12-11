From: "benys" <benys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc-overlay: make the etc overlay compatible with nixos-enter and nixos-install
Date: Wed, 11 Dec 2024 14:55:59 +0000
Message-ID: <364239.c2536226660@nixpkgs.nixlore.dev>
In-Reply-To: <364239@nixpkgs.nixlore.dev>
References: <364239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364239#issuecomment-2536226660
X-GitHub-Login: benys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried, patch is rejected (unstable?)
```
patching file nixos/modules/system/etc/etc-activation.nix
Hunk #1 FAILED at 15.
1 out of 1 hunk FAILED -- saving rejects to file nixos/modules/system/etc/etc-activation.nix.rej
patching file nixos/modules/system/etc/etc.nix
Hunk #1 FAILED at 250.
Hunk #2 FAILED at 321.
2 out of 2 hunks FAILED -- saving rejects to file nixos/modules/system/etc/etc.nix.rej
patching file pkgs/by-name/ni/nixos-enter/nixos-enter.sh
```
I will try check / check branch etc
