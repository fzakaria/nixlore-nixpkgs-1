From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensta: Add new package
Date: Tue, 11 Jun 2024 14:02:04 +0000
Message-ID: <298013.rc1634951394@nixpkgs.nixlore.dev>
In-Reply-To: <298013.rc1632430237@nixpkgs.nixlore.dev>
References: <298013@nixpkgs.nixlore.dev> <298013.rc1632430237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298013#discussion_r1634951394
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensta/package.nix b/pkgs/by-name/op/opensta/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +, fetchurl
> +, tcl
> +, tclreadline
> +, zlib
> +}:
> +
> +let
> +  cudd = stdenv.mkDerivation rec {

After that I wanna test it.
