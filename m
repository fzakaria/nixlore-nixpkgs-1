From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 21:02:23 +0000
Message-ID: <406740.rc2124922780@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.94d1959f333f@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.94d1959f333f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124922780
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -34,36 +30,33 @@ let
> [...]
>      trivial
> -    licenses
>      teams
>      sourceTypes
>      ;
>  
> -  inherit (stdenv) hostPlatform;
> +  cudaMajor = lib.versions.major cudaMajor;

Typo?
