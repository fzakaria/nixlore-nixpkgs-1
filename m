From: "bmwagner18" <bmwagner18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snander: init at 1.7.8
Date: Sun, 27 Apr 2025 00:08:13 +0000
Message-ID: <401003.rc2061854846@nixpkgs.nixlore.dev>
In-Reply-To: <401003.rc2056384438@nixpkgs.nixlore.dev>
References: <401003@nixpkgs.nixlore.dev> <401003.rc2056384438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401003#discussion_r2061854846
X-GitHub-Login: bmwagner18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snander/package.nix b/pkgs/by-name/sn/snander/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  makeWrapper,
> +  libusb1,
> +}:
> +
> +stdenv.mkDerivation rec {

I ended up leaving the `rec` in since I used the version from the package definition in `fetchFromGitHub`
