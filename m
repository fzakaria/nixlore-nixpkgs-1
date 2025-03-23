From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delugia-code: init at v2404.23
Date: Sun, 23 Mar 2025 06:42:09 +0000
Message-ID: <389348.rc2009027489@nixpkgs.nixlore.dev>
In-Reply-To: <389348.patch.226872e2a4f8@nixpkgs.nixlore.dev>
References: <389348@nixpkgs.nixlore.dev> <389348.patch.226872e2a4f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389348#discussion_r2009027489
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delugia-code/package.nix b/pkgs/by-name/de/delugia-code/package.nix
> @@ -0,0 +1,26 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +}:
> +stdenvNoCC.mkDerivation rec {

consider using [fixed-point arguments](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) with `mkDerivation` instead of `rec`.
