From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magma: fix test libs with static builds; fix 2.6.x build error
Date: Sat, 16 Mar 2024 00:20:06 +0000
Message-ID: <296249.rc1526987029@nixpkgs.nixlore.dev>
In-Reply-To: <296249.patch.bdfe55c4a8fe@nixpkgs.nixlore.dev>
References: <296249@nixpkgs.nixlore.dev> <296249.patch.bdfe55c4a8fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296249#discussion_r1526987029
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -8,18 +8,17 @@
> [...]
>  , gpuTargets ? [ ] # Non-CUDA targets, that is HIP
>  , rocmPackages
>  , lapack
>  , lib
>  , libpthreadstubs
>  , magmaRelease
>  , ninja
> +, pkgs

Can ask for `cudaPackages_11`
