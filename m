From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbench: 4.8.1 -> 4.9.4, build from source, rename package
Date: Wed, 31 Jan 2024 06:38:09 +0000
Message-ID: <279795.rc1472365654@nixpkgs.nixlore.dev>
In-Reply-To: <279795.rc1472224002@nixpkgs.nixlore.dev>
References: <279795@nixpkgs.nixlore.dev> <279795.rc1472224002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279795#discussion_r1472365654
X-GitHub-Login: dotlambda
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

Ah, I see you clarified the comment. Sounds good to me now.
