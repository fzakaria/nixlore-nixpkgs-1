From: "ShreyBana" <ShreyBana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Emulator not working on NixOS unstable
Date: Fri, 12 Apr 2024 08:38:37 +0000
Message-ID: <267176.c2051297056@nixpkgs.nixlore.dev>
In-Reply-To: <267176@nixpkgs.nixlore.dev>
References: <267176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267176#issuecomment-2051297056
X-GitHub-Login: ShreyBana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into the same issue as the OP. 
nix-info:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.84, NixOS, 24.05 (Uakari), 24.05pre609462.4cba8b53da47`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(shrey_bana): `"home-manager"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 
Android studio(canary) is installed via home manager.
I tried to run emulator via cli:
```
./emulator -list-avds
./emulator: error while loading shared libraries: libX11.so.6: cannot open shared object file: No such file or directory
```
Seems like it can't find libx11. Any suggestions ?
