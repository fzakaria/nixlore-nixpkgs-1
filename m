From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 15:26:39 +0000
Message-ID: <283768.rc1469764405@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1469551328@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1469551328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469764405
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netclient.nix b/nixos/modules/services/networking/netmaker/netclient.nix
> @@ -0,0 +1,76 @@
> +{ config, pkgs, lib, ... }:
> +let
> +  cfg = config.services.netclient;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ wexder ];
> +
> +  options.services.netclient = {

Are we sure we want to rename it? It was `servicet.netclient` for 3 months already https://github.com/NixOS/nixpkgs/commits/nixos-23.11/nixos/modules/services/networking/netclient.nix
