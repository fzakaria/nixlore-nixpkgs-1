From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogihome: init at 1.22.1
Date: Mon, 28 Apr 2025 07:34:37 +0000
Message-ID: <402203.rc2063058052@nixpkgs.nixlore.dev>
In-Reply-To: <402203.patch.3d79a4a1e26e@nixpkgs.nixlore.dev>
References: <402203@nixpkgs.nixlore.dev> <402203.patch.3d79a4a1e26e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402203#discussion_r2063058052
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
> @@ -0,0 +1,136 @@
> +{
> +  lib,
> +  stdenv,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  makeWrapper,

Prefer `makeBinaryWrapper`
