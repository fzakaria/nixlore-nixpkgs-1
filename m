From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remind: 05.00.01 -> 05.00.02
Date: Sat, 27 Jul 2024 18:34:03 +0000
Message-ID: <330300.rc1694001623@nixpkgs.nixlore.dev>
In-Reply-To: <330300.rc1693703344@nixpkgs.nixlore.dev>
References: <330300@nixpkgs.nixlore.dev> <330300.rc1693703344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330300#discussion_r1694001623
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
> @@ -1,32 +1,36 @@
> [...]
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  tk,
> +  tcllib,
> +  tcl,
> +  tkremind ? true,

Now it has a Wiki page!

https://wiki.nixos.org/wiki/Nix_Cookbook#Deprecating_a_specific_input_parameter_in_mkDerivation-style_packages
