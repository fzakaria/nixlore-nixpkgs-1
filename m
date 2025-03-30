From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkly{,-qt5}: init at 0.5.18
Date: Sun, 30 Mar 2025 06:53:45 +0000
Message-ID: <367614.rc2020080794@nixpkgs.nixlore.dev>
In-Reply-To: <367614.patch.ebeba5c57e3d@nixpkgs.nixlore.dev>
References: <367614@nixpkgs.nixlore.dev> <367614.patch.ebeba5c57e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367614#discussion_r2020080794
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darkly/package.nix b/pkgs/by-name/da/darkly/package.nix
> @@ -0,0 +1,72 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  ninja,
> +  kdePackages,
> +  qtPackages ? kdePackages,

This feels a bit smelly to me, but I honestly don't have a better idea either.
