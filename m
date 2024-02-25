From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: provide multiple versions
Date: Sun, 25 Feb 2024 17:13:54 +0000
Message-ID: <276292.rc1501861466@nixpkgs.nixlore.dev>
In-Reply-To: <276292.patch.ef321a0ed68c@nixpkgs.nixlore.dev>
References: <276292@nixpkgs.nixlore.dev> <276292.patch.ef321a0ed68c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276292#discussion_r1501861466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/derivation.nix b/pkgs/games/papermc/derivation.nix
> @@ -0,0 +1,45 @@
> +{ lib, stdenvNoCC, fetchurl, makeBinaryWrapper, jre, version, hash, ... }:

```suggestion
{ lib, stdenvNoCC, fetchurl, makeBinaryWrapper, jre, version, hash }:

```
