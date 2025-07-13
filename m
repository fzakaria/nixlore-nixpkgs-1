From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use HTTPS sources where possible
Date: Sun, 13 Jul 2025 16:09:36 +0000
Message-ID: <423837.rc2203437966@nixpkgs.nixlore.dev>
In-Reply-To: <423837.patch.464f61e36532@nixpkgs.nixlore.dev>
References: <423837@nixpkgs.nixlore.dev> <423837.patch.464f61e36532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423837#discussion_r2203437966
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
>      '';
>      homepage = "http://www.mcs.anl.gov/mpi/mpich2/";
>      license = {
> -      url = "http://git.mpich.org/mpich.git/blob/a385d6d0d55e83c3709ae851967ce613e892cd21:/COPYRIGHT";
> +      url = "https://git.mpich.org/mpich.git/blob/a385d6d0d55e83c3709ae851967ce613e892cd21:/COPYRIGHT";
>        fullName = "MPICH license (permissive)";

Here's another license.
