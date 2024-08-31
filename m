From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-pyright: migrate from nodePackages
Date: Sat, 31 Aug 2024 06:18:06 +0000
Message-ID: <327171.rc1739617073@nixpkgs.nixlore.dev>
In-Reply-To: <327171.patch.eaff6e79d413@nixpkgs.nixlore.dev>
References: <327171@nixpkgs.nixlore.dev> <327171.patch.eaff6e79d413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327171#discussion_r1739617073
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coc-pyright/package.nix b/pkgs/by-name/co/coc-pyright/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +}:
> +
> +buildNpmPackage {
> +  pname = "coc-pyright";
> +  version = "1.1.371";

Looks like there is a new release, how about updating?
https://github.com/fannheyward/coc-pyright/commit/7a765863fab5b3345018377b47203e8cfb30b4e3
