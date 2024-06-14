From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spatial-shell: init at 7
Date: Fri, 14 Jun 2024 12:42:55 +0000
Message-ID: <317394.rc1639764812@nixpkgs.nixlore.dev>
In-Reply-To: <317394.rc1628783725@nixpkgs.nixlore.dev>
References: <317394@nixpkgs.nixlore.dev> <317394.rc1628783725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317394#discussion_r1639764812
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ezjsonm-encoding/default.nix b/pkgs/development/ocaml-modules/ezjsonm-encoding/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, fetchurl, buildDunePackage, ezjsonm }:
> +
> +buildDunePackage rec {
> +  pname = "ezjsonm-encoding";
> +  version = "2.0.0";
> +
> +  duneVersion = "3";
> +

Removed
