From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphhopper: init at 10.2
Date: Wed, 16 Apr 2025 07:10:08 +0000
Message-ID: <394116.rc2046234655@nixpkgs.nixlore.dev>
In-Reply-To: <394116.patch.d79dde0c98d7@nixpkgs.nixlore.dev>
References: <394116@nixpkgs.nixlore.dev> <394116.patch.d79dde0c98d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394116#discussion_r2046234655
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphhopper/package.nix b/pkgs/by-name/gr/graphhopper/package.nix
> @@ -0,0 +1,149 @@
> +{
> +  fetchFromGitHub,
> +  stdenv,
> +  jre,
> +  maven,
> +  fetchurl,
> +  makeWrapper,
> +  lib,

Logical and alphabetical ordering

```suggestion
  lib,
  stdenv,
  fetchFromGitHub,
  fetchurl,

  jre,
  makeWrapper,
  maven,
```
