From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libitl: init at 0.1.8
Date: Mon, 27 May 2024 07:43:34 +0000
Message-ID: <314794.rc1615615312@nixpkgs.nixlore.dev>
In-Reply-To: <314794.rc1615147444@nixpkgs.nixlore.dev>
References: <314794@nixpkgs.nixlore.dev> <314794.rc1615147444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314794#discussion_r1615615312
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libitl/package.nix b/pkgs/by-name/li/libitl/package.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchFromGitHub, cmake }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libitl";
> +  version = "0.1.8";

Version should point to an upstream Git tag, if it's not present or if it's way too old, you can pin src to a specific commit, but then you'll have to set version as `VERSION-unstable-YYYY-MM-DD`, more on that [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming).
