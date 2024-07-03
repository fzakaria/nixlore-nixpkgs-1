From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Wed, 03 Jul 2024 00:12:10 +0000
Message-ID: <288895.rc1663317383@nixpkgs.nixlore.dev>
In-Reply-To: <288895.rc1662853628@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.rc1662853628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1663317383
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  alglib,
> +  unzip,
> +}:
> +
> +stdenv.mkDerivation rec {

stdenv and buildInputs = [ stdenv.cc.cc.lib ] worked fine earlier
