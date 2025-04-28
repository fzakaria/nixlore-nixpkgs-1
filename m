From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] petsc: fixup petscvariable; add external package superlu_dist
Date: Mon, 28 Apr 2025 21:40:42 +0000
Message-ID: <400357.rc2064829932@nixpkgs.nixlore.dev>
In-Reply-To: <400357.patch.20bb2242ed8c@nixpkgs.nixlore.dev>
References: <400357@nixpkgs.nixlore.dev> <400357.patch.20bb2242ed8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400357#discussion_r2064829932
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -208,6 +213,26 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  # add compile and link flags in lib/petsc/conf/petscvariables

Why's this not handled by upstream build system?
