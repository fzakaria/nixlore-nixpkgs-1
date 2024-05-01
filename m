From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Wed, 01 May 2024 07:00:10 +0000
Message-ID: <307833.rc1585951915@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1585951915
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materialx/package.nix b/pkgs/by-name/ma/materialx/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  darwin,
> +  libX11,
> +  libXt,
> +  libGL,
> +  openimageio,
> +  imath,
> +  python3Packages,
> +  python3

~~I've seen a preference for formatting package attributes with a leading comma:~~
```suggestion
{ lib
, stdenv
, fetchFromGitHub
, cmake
, darwin
, libX11
, libXt
, libGL
, openimageio
, imath
, python3Packages
, python3
```
