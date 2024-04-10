From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11-provider: init at 0.3
Date: Wed, 10 Apr 2024 06:17:00 +0000
Message-ID: <300411.rc1558903894@nixpkgs.nixlore.dev>
In-Reply-To: <300411.rc1558889012@nixpkgs.nixlore.dev>
References: <300411@nixpkgs.nixlore.dev> <300411.rc1558889012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300411#discussion_r1558903894
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkcs11-provider/package.nix b/pkgs/by-name/pk/pkcs11-provider/package.nix
> @@ -0,0 +1,47 @@
> +{ lib, stdenv, fetchFromGitHub, runCommandLocal
> +, openssl, nss, p11-kit
> +, opensc, gnutls, expect
> +, autoconf, autoconf-archive, automake, pkg-config, libtool
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pkcs11-provider";

Yeah I stuck with the original project name for congruency with [pkcs11helper](https://search.nixos.org/packages?channel=23.11&size=50&sort=relevance&type=packages&query=pkcs11) and similar.
