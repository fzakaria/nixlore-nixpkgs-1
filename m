From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saman_ttf: init at 1.001
Date: Thu, 26 Jun 2025 20:51:33 +0000
Message-ID: <418061.rc2169986668@nixpkgs.nixlore.dev>
In-Reply-To: <418061.patch.6df26a5244e1@nixpkgs.nixlore.dev>
References: <418061@nixpkgs.nixlore.dev> <418061.patch.6df26a5244e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418061#discussion_r2169986668
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/saman_ttf/package.nix b/pkgs/by-name/sa/saman_ttf/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  unzip,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

`finalAttrs` is usually preferred over `rec` because [it works better with overriding](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes)
