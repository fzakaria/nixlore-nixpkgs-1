From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amd-libflame: fix various build errors
Date: Tue, 14 Nov 2023 00:23:46 +0000
Message-ID: <267237.rc1391840512@nixpkgs.nixlore.dev>
In-Reply-To: <267237.rc1391764825@nixpkgs.nixlore.dev>
References: <267237@nixpkgs.nixlore.dev> <267237.rc1391764825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267237#discussion_r1391840512
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/amd-libflame/default.nix b/pkgs/development/libraries/science/math/amd-libflame/default.nix
> @@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
>      description = "LAPACK-compatible linear algebra library optimized for AMD CPUs";
>      homepage = "https://developer.amd.com/amd-aocl/blas-library/";
>      license = licenses.bsd3;
> -    maintainers = [ maintainers.markuskowa ];

fixed
