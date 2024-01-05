From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/labwc: init
Date: Fri, 05 Jan 2024 14:50:19 +0000
Message-ID: <278819.rc1442970928@nixpkgs.nixlore.dev>
In-Reply-To: <278819.rc1442866027@nixpkgs.nixlore.dev>
References: <278819@nixpkgs.nixlore.dev> <278819.rc1442866027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278819#discussion_r1442970928
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/labwc.nix b/nixos/modules/programs/wayland/labwc.nix
> @@ -0,0 +1,23 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.programs.labwc;
> +in
> +{
> +  options.programs.labwc = {

Done.
