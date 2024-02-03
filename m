From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] openblas: update URLs, upstream repo was moved
Date: Sat, 03 Feb 2024 06:55:45 +0000
Message-ID: <284960.rc1476998351@nixpkgs.nixlore.dev>
In-Reply-To: <284960.rc1470771321@nixpkgs.nixlore.dev>
References: <284960@nixpkgs.nixlore.dev> <284960.rc1470771321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284960#discussion_r1476998351
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -220,7 +220,7 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      # Write pkgconfig aliases. Upstream report:
> -    # https://github.com/xianyi/OpenBLAS/issues/1740
> +    # https://github.com/OpenMathLib/OpenBLAS/issues/1740

There's practically no waste on staging, as everything gets to rebuild anyway.
