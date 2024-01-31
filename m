From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbench: 4.8.1 -> 4.9.4, build from source, rename package
Date: Wed, 31 Jan 2024 06:13:43 +0000
Message-ID: <279795.rc1472349665@nixpkgs.nixlore.dev>
In-Reply-To: <279795.rc1472224002@nixpkgs.nixlore.dev>
References: <279795@nixpkgs.nixlore.dev> <279795.rc1472224002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279795#discussion_r1472349665
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blockbench/package.nix b/pkgs/by-name/bl/blockbench/package.nix
> @@ -0,0 +1,83 @@
> +{ lib
> +, buildNpmPackage
> +, fetchFromGitHub
> +, imagemagick
> +, makeWrapper
> +, makeDesktopItem
> +, copyDesktopItems
> +, electron # Note: running with electron_26 leads to a crash after a few seconds

I am not sure I get what you mean, does it not crash for you with `electron_26`? And yes, it seems to work with `electron_28`.
