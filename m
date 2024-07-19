From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Fri, 19 Jul 2024 10:40:24 +0000
Message-ID: <295432.rc1684191875@nixpkgs.nixlore.dev>
In-Reply-To: <295432.r2187920854@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.r2187920854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1684191875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +, jdk17
> +, lib
> +, makeWrapper
> +, testers
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "dita-ot";

This must be pname
