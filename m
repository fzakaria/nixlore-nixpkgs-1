From: "konsti219" <konsti219@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox-modules 7.0.12-6.9
Date: Sat, 18 May 2024 13:59:40 +0000
Message-ID: <312336.c2118833812@nixpkgs.nixlore.dev>
In-Reply-To: <312336@nixpkgs.nixlore.dev>
References: <312336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312336#issuecomment-2118833812
X-GitHub-Login: konsti219
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only happens for me if `boot.kernelPackages = pkgs.linuxPackages_latest;` is set.
It worked fine with kernel `6.8`, but it now seems to break with kernel `6.9.0`.

My system info:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.0, NixOS, 23.11 (Tapir), 23.11.20240514.9ddcaff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-hardware"`
 - channels(konsti): `"nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
