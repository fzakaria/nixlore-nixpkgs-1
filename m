From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] petsc: refactor and add petsc4py support
Date: Wed, 05 Feb 2025 15:00:40 +0000
Message-ID: <379406.rc1943108236@nixpkgs.nixlore.dev>
In-Reply-To: <379406.rc1942982070@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev> <379406.rc1942982070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406#discussion_r1943108236
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -29,11 +29,11 @@ assert petsc-withp4est -> p4est.mpiSupport;
>  
>  stdenv.mkDerivation rec {
>    pname = "petsc";
> -  version = "3.21.4";
> +  version = "3.22.3";
>  
>    src = fetchzip {

This tarball link is the alternative download method  recommended by petsc, see https://petsc.org/release/install/download. An other method is to fetch the git release in gitlab. Both are welcomed.
