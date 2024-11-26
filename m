From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio_achievement_enabler_linux: init at 1.3
Date: Tue, 26 Nov 2024 18:06:32 +0000
Message-ID: <357431.rc1859026880@nixpkgs.nixlore.dev>
In-Reply-To: <357431.r2462353255@nixpkgs.nixlore.dev>
References: <357431@nixpkgs.nixlore.dev> <357431.r2462353255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357431#discussion_r1859026880
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio_achievement_enabler/package.nix b/pkgs/by-name/fa/factorio_achievement_enabler/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  lib,

Nit (non-blocking): usually lib comes first, then stdenv
