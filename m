From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Fri, 26 Jul 2024 23:33:43 +0000
Message-ID: <326623.rc1693690334@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1693663077@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1693663077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1693690334
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -1,43 +1,116 @@
>  { config, lib, pkgs, ... }:
> -
>  let
> +  json = pkgs.formats.json { };
>    cfg = config.programs.openvpn3;

Given that all of this imports are specific to building module options, is it worth importing them for the whole module?
