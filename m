From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Lomiri shell package, modules & tests: init
Date: Sun, 14 Apr 2024 19:42:40 +0000
Message-ID: <292872.rc1564893428@nixpkgs.nixlore.dev>
In-Reply-To: <292872.rc1564881160@nixpkgs.nixlore.dev>
References: <292872@nixpkgs.nixlore.dev> <292872.rc1564881160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292872#discussion_r1564893428
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
> @@ -0,0 +1,165 @@
> +{ config, pkgs, lib, ... }:
> +
> +let
> +  cfg = config.services.desktopManager.lomiri;
> +in {
> +  options.services.desktopManager.lomiri= {
> +    enable = lib.mkEnableOption (lib.mdDoc ''

Ah right, I saw https://github.com/NixOS/nixpkgs/pull/303841 yesterday but forgot to subscribe to it & address the removal here. Thanks!
