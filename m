From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crictty: init at 0.1.2
Date: Wed, 11 Jun 2025 13:11:33 +0000
Message-ID: <415817.rc2140097845@nixpkgs.nixlore.dev>
In-Reply-To: <415817.patch.1649ea3c0992@nixpkgs.nixlore.dev>
References: <415817@nixpkgs.nixlore.dev> <415817.patch.1649ea3c0992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415817#discussion_r2140097845
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crictty/package.nix b/pkgs/by-name/cr/crictty/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  versionCheckHook,
> +}:
> +
> +buildGoModule rec {

consider using finalAttrs?
