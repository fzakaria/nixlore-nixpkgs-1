From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sun, 11 Feb 2024 01:01:31 +0000
Message-ID: <287399.rc1485398211@nixpkgs.nixlore.dev>
In-Reply-To: <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1485398211
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -1,104 +1,28 @@
>  { config, lib, pkgs, ... }:
>  
>  let
> -  inherit (lib) mdDoc mkEnableOption mkIf mkOption types;
> +  inherit (lib) mkEnableOption mkIf mkOption types;
>    cfg = config.services.logiops;
> +  format = pkgs.formats.logiops { };

Just for clarification, is this supposed to be `pkgs.formats.logiops` or `pkgs.formats.libconfig`?
