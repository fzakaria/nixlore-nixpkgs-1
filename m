From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Sat, 30 Mar 2024 23:19:02 +0000
Message-ID: <298388.rc1545509900@nixpkgs.nixlore.dev>
In-Reply-To: <298388.patch.c3848d59c950@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.patch.c3848d59c950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1545509900
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix
> @@ -21,57 +22,18 @@
> [...]
> +, tensileLazyLib ? false
>  , tensileLibFormat ? "msgpack"
>  , gpuTargets ? [ "all" ]
>  }:
>  
> -let
> -  # NOTE: Update the default GPU targets on every update
> -  gfx80 = (rocblas.override {

It looks like the `rocblas` argument is unused now.
