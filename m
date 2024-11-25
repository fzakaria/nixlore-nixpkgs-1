From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: switch to new sdk pattern on darwin
Date: Mon, 25 Nov 2024 07:13:36 +0000
Message-ID: <358790.rc1855954120@nixpkgs.nixlore.dev>
In-Reply-To: <358790.patch.71fbdd81909d@nixpkgs.nixlore.dev>
References: <358790@nixpkgs.nixlore.dev> <358790.patch.71fbdd81909d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358790#discussion_r1855954120
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -35,25 +33,11 @@ in stdenv.mkDerivation {
> [...]
> -      Security
> -      ApplicationServices
> -      CoreText
> -      IOSurface
> -      ImageIO
> -      OpenGL
> -      GLUT
> +        apple-sdk

This does nothing; `apple-sdk` is already part of the standard environment. It can be omitted.
