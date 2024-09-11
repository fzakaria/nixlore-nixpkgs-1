From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wakapi: 2.11.2 -> 2.12.0; modernize
Date: Wed, 11 Sep 2024 18:32:27 +0000
Message-ID: <340779.rc1755303206@nixpkgs.nixlore.dev>
In-Reply-To: <340779.patch.7bee8c8cd9a6@nixpkgs.nixlore.dev>
References: <340779@nixpkgs.nixlore.dev> <340779.patch.7bee8c8cd9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340779#discussion_r1755303206
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wakapi/package.nix b/pkgs/by-name/wa/wakapi/package.nix
> @@ -1,17 +1,23 @@
> [...]
> +{
> +  lib,
> +  buildGo123Module,
> +  fetchFromGitHub,
> +}:
> +let
> +  version = "2.12.0";
> +in

I get the idea is to not use `rec {` but will @r-ryantm be able to still do auto updates with that?
