From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Sat, 30 Mar 2024 23:25:19 +0000
Message-ID: <298388.rc1545510528@nixpkgs.nixlore.dev>
In-Reply-To: <298388.patch.c3848d59c950@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.patch.c3848d59c950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1545510528
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix
> @@ -94,6 +56,7 @@ in stdenv.mkDerivation (finalAttrs: {
>      cmake
>      rocm-cmake
>      clr
> +    tensile

This should probably not be in here if `buildTensile` is false.
