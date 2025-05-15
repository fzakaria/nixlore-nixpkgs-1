From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python31{2,3}Packages.pysequoia: 0.1.26 -> 0.1.28
Date: Thu, 15 May 2025 10:39:24 +0000
Message-ID: <407309.rc2090871443@nixpkgs.nixlore.dev>
In-Reply-To: <407309.patch.055fa7414350@nixpkgs.nixlore.dev>
References: <407309@nixpkgs.nixlore.dev> <407309.patch.055fa7414350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407309#discussion_r2090871443
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysequoia/default.nix b/pkgs/development/python-modules/pysequoia/default.nix
> @@ -5,18 +5,12 @@
> [...]
> -  pcsclite,
>    stdenv,
> -  libiconv,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pysequoia";
> -  version = "0.1.26";

The hashes were not updated! Please use `nix-commit` to avoid this mistake.
