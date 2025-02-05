From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] petsc: refactor and add petsc4py support
Date: Wed, 05 Feb 2025 13:50:45 +0000
Message-ID: <379406.rc1942982070@nixpkgs.nixlore.dev>
In-Reply-To: <379406.patch.120cb83d3bd8@nixpkgs.nixlore.dev>
References: <379406@nixpkgs.nixlore.dev> <379406.patch.120cb83d3bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379406#discussion_r1942982070
X-GitHub-Login: NickCao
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

Can we fetch the source code from https://gitlab.com/petsc/petsc, which would make future reviews easier.
