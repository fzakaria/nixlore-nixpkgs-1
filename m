From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] build-support/php: set `COMPOSER_ROOT_VERSION` environment variable
Date: Sun, 25 Feb 2024 12:25:03 +0000
Message-ID: <285828.rc1501810335@nixpkgs.nixlore.dev>
In-Reply-To: <285828.patch.8d0197fe1e40@nixpkgs.nixlore.dev>
References: <285828@nixpkgs.nixlore.dev> <285828.patch.8d0197fe1e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285828#discussion_r1501810335
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phpcbf/default.nix b/pkgs/development/php-packages/phpcbf/default.nix
> @@ -1,35 +1,27 @@
> -{ mkDerivation, fetchurl, lib, php, makeWrapper }:
> +{ stdenv

File can be removed, it is now dead code.
