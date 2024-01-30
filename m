From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] openblas: update URLs, upstream repo was moved
Date: Tue, 30 Jan 2024 08:35:30 +0000
Message-ID: <284960.rc1470771321@nixpkgs.nixlore.dev>
In-Reply-To: <284960.patch.48dc1dba06b1@nixpkgs.nixlore.dev>
References: <284960@nixpkgs.nixlore.dev> <284960.patch.48dc1dba06b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284960#discussion_r1470771321
X-GitHub-Login: panicgh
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

If I did not change this, there would be no rebuilds. Is it ok to leave in the old URL for less wasted CPU time?
