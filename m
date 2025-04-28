From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-menu: init at 0-unstable-2024-06-18
Date: Mon, 28 Apr 2025 06:30:51 +0000
Message-ID: <320916.rc2062970180@nixpkgs.nixlore.dev>
In-Reply-To: <320916.patch.27a8d1d5299f@nixpkgs.nixlore.dev>
References: <320916@nixpkgs.nixlore.dev> <320916.patch.27a8d1d5299f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320916#discussion_r2062970180
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra-menu/package.nix b/pkgs/by-name/hy/hydra-menu/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation rec {

suggestion: use finalAttrs pattern instead of rec.
