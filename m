From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: plymouth-theme-charge
Date: Mon, 05 Aug 2024 15:43:47 +0000
Message-ID: <331108.c2269379440@nixpkgs.nixlore.dev>
In-Reply-To: <331108@nixpkgs.nixlore.dev>
References: <331108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331108#issuecomment-2269379440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is just the charge theme with some changed settings.
https://gitlab.com/redhat/centos-stream/rpms/plymouth/-/blob/c10s/plymouth.spec?ref_type=heads#L267

You can copy that by using boot.plymouth.themePackages and boot.plymouth.theme 

See https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/system/boot/plymouth.nix#L14 for an example how to package a plymout theme pkgs.plasma5Packages.breeze-plymouth
