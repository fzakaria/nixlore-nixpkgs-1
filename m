From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib_4: 4.5.5 -> 4.6
Date: Wed, 12 Feb 2025 23:51:39 +0000
Message-ID: <372230.rc1953568487@nixpkgs.nixlore.dev>
In-Reply-To: <372230.rc1942647842@nixpkgs.nixlore.dev>
References: <372230@nixpkgs.nixlore.dev> <372230.rc1942647842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372230#discussion_r1953568487
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hamlib/4.nix b/pkgs/development/libraries/hamlib/4.nix
> @@ -22,11 +22,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "hamlib";
> -  version = "4.5.5";
> +  version = "4.6";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";

@SuperSandro2000 Thanks for the review. I've included all your suggested changes.. 
..looking forward to your re-review...
