From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init programs.gns3
Date: Sun, 26 Nov 2023 00:04:23 +0000
Message-ID: <270005.rc1405268609@nixpkgs.nixlore.dev>
In-Reply-To: <270005.rc1405256460@nixpkgs.nixlore.dev>
References: <270005@nixpkgs.nixlore.dev> <270005.rc1405256460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270005#discussion_r1405268609
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gns3.nix b/nixos/modules/programs/gns3.nix
> @@ -0,0 +1,110 @@
> +{ pkgs, config, lib, ... }:
> +
> +with lib;

No, it is not.
Prefix them or write an explicit `inherit (lib)` listing.
