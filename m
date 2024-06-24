From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.eigenpy: 3.6.0 -> 3.7.0, build with buildPythonPackage
Date: Mon, 24 Jun 2024 10:05:53 +0000
Message-ID: <320945.rc1650747019@nixpkgs.nixlore.dev>
In-Reply-To: <320945.rc1650717034@nixpkgs.nixlore.dev>
References: <320945@nixpkgs.nixlore.dev> <320945.rc1650717034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320945#discussion_r1650747019
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
> @@ -11,15 +11,16 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +buildPythonPackage rec {
>    pname = "eigenpy";
> -  version = "3.6.0";
> +  version = "3.7.0";
> +  pyproject = false; # Built with cmake

https://github.com/NixOS/nixpkgs/pull/294870#discussion_r1519021679
