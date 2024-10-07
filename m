From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 07 Oct 2024 21:57:49 +0000
Message-ID: <326623.rc1790927421@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1693663077@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1693663077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1790927421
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

Done :white_check_mark:
