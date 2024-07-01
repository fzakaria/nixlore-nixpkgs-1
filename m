From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: 3.15.5 -> 4.0.0
Date: Mon, 01 Jul 2024 14:12:27 +0000
Message-ID: <320502.rc1661120990@nixpkgs.nixlore.dev>
In-Reply-To: <320502.rc1661085159@nixpkgs.nixlore.dev>
References: <320502@nixpkgs.nixlore.dev> <320502.rc1661085159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320502#discussion_r1661120990
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
> @@ -1,42 +1,57 @@
>  {
>    lib,
>    stdenv,
> -  fetchurl,
> -  zlib,
>    bzip2,
>    cmake,
> +  fetchurl,

Sorry, had to rebuild as tarballs seems to differ... and tests are not passing anymore...  still checking why...
