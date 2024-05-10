From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3 : Patch specific test causing build failure for Athena-Nyx cybersecurity roles
Date: Fri, 10 May 2024 08:34:05 +0000
Message-ID: <308157.rc1596455696@nixpkgs.nixlore.dev>
In-Reply-To: <308157.patch.ac6466730f77@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev> <308157.patch.ac6466730f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157#discussion_r1596455696
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
> @@ -1,9 +1,4 @@
> -{ lib
> -, buildPythonPackage
> -, fetchPypi
> -, pkgs
> -, python
> -}:
> +{ lib, buildPythonPackage, fetchPypi, pkgs, python }:

Please keep it one entry per line.
