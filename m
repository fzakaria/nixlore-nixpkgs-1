From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: add ifc support
Date: Sun, 27 Oct 2024 15:32:16 +0000
Message-ID: <330190.rc1818125265@nixpkgs.nixlore.dev>
In-Reply-To: <330190.rc1817402370@nixpkgs.nixlore.dev>
References: <330190@nixpkgs.nixlore.dev> <330190.rc1817402370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330190#discussion_r1818125265
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -210,6 +215,14 @@ stdenv.mkDerivation (finalAttrs: {
>        mechanical engineering and architecture. Whether you are a hobbyist, a
>        programmer, an experienced CAD user, a student or a teacher, you will feel
>        right at home with FreeCAD.
> +



Thanks for educating me on the problem about the configuration via input parameters. But, to be honest, I don't understand what your suggestion is. How should I implement optional ifcopenshell support? Is my code ok or is there a better way to do it?


>>   I think all packages should just do that
>
> All packages can't do that. Indeed no package can do that.

Here I'm speaking specifically about documenting in longDescription so that it appears in search.nixos.org (I feel like we are mixing this with the `ifcSupport` option maybe?). Are you saying that there is no way to document the different options of a package there and that people do need to check the source code to learn about the customization possibilities?
