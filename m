From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] R: 4.4.3 -> 4.5.0
Date: Fri, 23 May 2025 06:21:50 +0000
Message-ID: <399350.rc2103887011@nixpkgs.nixlore.dev>
In-Reply-To: <399350.patch.f4352695bfd9@nixpkgs.nixlore.dev>
References: <399350@nixpkgs.nixlore.dev> <399350.patch.f4352695bfd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399350#discussion_r2103887011
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -51,15 +51,15 @@ assert (!blas.isILP64) && (!lapack.isILP64);
> [...]
>    src =
>      let
>        inherit (finalAttrs) pname version;
>      in
>      fetchurl {
>        url = "https://cran.r-project.org/src/base/R-${lib.versions.major version}/${pname}-${version}.tar.gz";
> -      sha256 = "sha256-DZPSJEQt6iU8KwhvCI220NPP2bWSzVSW6MshQ+kPyeg=";
> +      sha256 = "sha256-OzPqET4NHdyXk4dNWUnOwsc4b2bkq/sc75rsIoRsPOE=";

Optional:
```suggestion
      hash = "sha256-OzPqET4NHdyXk4dNWUnOwsc4b2bkq/sc75rsIoRsPOE=";
```
