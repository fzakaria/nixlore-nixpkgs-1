From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Mon, 19 Feb 2024 19:00:12 +0000
Message-ID: <277531.rc1494936503@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1477346157@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1477346157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1494936503
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/termfilechooser.nix b/nixos/modules/config/xdg/portals/termfilechooser.nix
> @@ -0,0 +1,79 @@
> +{ config
> +, pkgs
> +, lib
> +, ...
> +}:
> +let
> +  cfg = config.xdg.portal.termfilechooser;
> +  package = pkgs.xdg-desktop-portal-termfilechooser;

Add in the last commit
