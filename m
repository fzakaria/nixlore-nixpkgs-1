From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Sat, 30 Nov 2024 21:25:05 +0000
Message-ID: <323382.rc1864558503@nixpkgs.nixlore.dev>
In-Reply-To: <323382.r2471166164@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.r2471166164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1864558503
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
> @@ -1,39 +1,48 @@
> [...]
> -, python3Packages
> -, fetchPypi
> -, p7zip
> -, archiveSupport ? true
> -}:
> -
> -mkDerivationWith python3Packages.buildPythonApplication rec {
> +{ stdenv, lib, qt6, python3Packages, fetchFromGitHub, p7zip

It would be nice to have this file formatted.
