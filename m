From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Lomiri shell package, modules & tests: init
Date: Tue, 12 Mar 2024 12:50:25 +0000
Message-ID: <292872.rc1521409405@nixpkgs.nixlore.dev>
In-Reply-To: <292872.r1930968927@nixpkgs.nixlore.dev>
References: <292872@nixpkgs.nixlore.dev> <292872.r1930968927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292872#discussion_r1521409405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/lomiri.nix b/nixos/modules/programs/lomiri.nix
> @@ -0,0 +1,160 @@
> +{ config, pkgs, lib, ... }:
> +
> +let
> +  cfg = config.programs.lomiri;
> +in {
> +  options.programs.lomiri= {
> +    enable = lib.mkEnableOption (lib.mdDoc ''
> +      the Lomiri graphical shell (formerly known as Unity8)'');

I am not sure if adding a line break here breaks the docs.
