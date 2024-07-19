From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rinutils: 0.10.2 -> 0.10.3
Date: Fri, 19 Jul 2024 12:52:01 +0000
Message-ID: <327993.rc1684335317@nixpkgs.nixlore.dev>
In-Reply-To: <327993.rc1683582180@nixpkgs.nixlore.dev>
References: <327993@nixpkgs.nixlore.dev> <327993.rc1683582180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327993#discussion_r1684335317
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rinutils/default.nix b/pkgs/development/libraries/rinutils/default.nix
> @@ -7,22 +7,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "rinutils";
> -  version = "0.10.2";
> +  version = "0.10.3";
>  
>    src = fetchurl {

The upstream-packaged release tarball we’re getting here also contains a CMake module from https://github.com/shlomif/shlomif-cmake-modules that’s not in the Git tree. Figuring out which version of that is needed would complicate version bumps somewhat, but nothing too onerous. I would appreciate any help or references for writing unpackPhase for a package with two entries in `srcs`, though, because I’ve never succeeded at that.
