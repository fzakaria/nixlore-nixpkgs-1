From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python31{2,3}Packages.pysequoia: 0.1.26 -> 0.1.28
Date: Thu, 15 May 2025 12:04:35 +0000
Message-ID: <407309.rc2091017106@nixpkgs.nixlore.dev>
In-Reply-To: <407309.rc2090871443@nixpkgs.nixlore.dev>
References: <407309@nixpkgs.nixlore.dev> <407309.rc2090871443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407309#discussion_r2091017106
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

Oh I'm sorry, I meant `nix-update` (Freudian slip when thinking about `nix-update --commit`). URL is:

https://github.com/Mic92/nix-update
