From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: 0.21-unstable-2021-09-01 -> 0.22
Date: Sat, 28 Dec 2024 15:18:23 +0000
Message-ID: <368294.rc1898941129@nixpkgs.nixlore.dev>
In-Reply-To: <368294.patch.88b274611d59@nixpkgs.nixlore.dev>
References: <368294@nixpkgs.nixlore.dev> <368294.patch.88b274611d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368294#discussion_r1898941129
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -60,12 +50,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "CXXFLAGS=-std=c++11"
> +    "CXXFLAGS=-std=c++14"
>    ];
>  
>    doInstallCheck = true;
>  
> -  nativeInstallCheckInputs = [ kyua ];
> +  nativeInstallCheckInputs = [

please revert this reformatting.
