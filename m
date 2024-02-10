From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sat, 10 Feb 2024 19:46:57 +0000
Message-ID: <287399.rc1485228851@nixpkgs.nixlore.dev>
In-Reply-To: <287399.rc1485121637@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.rc1485121637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1485228851
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,164 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  inherit (lib) mdDoc mkEnableOption mkIf mkOption types;
> +  cfg = config.services.keyd;

Ah sorry for the confusion, I must've missed this when copying over some code from a different service's setup.
