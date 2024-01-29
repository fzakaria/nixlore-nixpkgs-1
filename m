From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docfd: init at 2.1.0
Date: Mon, 29 Jan 2024 09:03:02 +0000
Message-ID: <284500.rc1469268760@nixpkgs.nixlore.dev>
In-Reply-To: <284500.rc1469161424@nixpkgs.nixlore.dev>
References: <284500@nixpkgs.nixlore.dev> <284500.rc1469161424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284500#discussion_r1469268760
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docfd/package.nix b/pkgs/by-name/do/docfd/package.nix
> @@ -0,0 +1,47 @@
> +{ lib, ocamlPackages, fetchFromGitHub, python3, dune_3, makeWrapper, poppler_utils }:
> +
> +ocamlPackages.buildDunePackage rec {
> +  pname = "docfd";
> +  version = "2.1.0";
> +
> +  minimalOcamlVersion = "5.1";

> Typo?

Many thanks for that! That was a tricky one to spot.
