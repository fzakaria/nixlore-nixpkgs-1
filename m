From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 23.1.7 -> 23.3.1, bump patches
Date: Thu, 14 Dec 2023 10:52:58 +0000
Message-ID: <274177.rc1426559992@nixpkgs.nixlore.dev>
In-Reply-To: <274177.patch.4f9b3a7ec30f@nixpkgs.nixlore.dev>
References: <274177@nixpkgs.nixlore.dev> <274177.patch.4f9b3a7ec30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274177#discussion_r1426559992
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -99,7 +99,7 @@ let
>    # FIXME: these should really go into some sort of versioned LLVM package set
>    rust-bindgen' = buildPackages.rust-bindgen.override {
>      rust-bindgen-unwrapped = buildPackages.rust-bindgen.unwrapped.override {
> -      clang = buildPackages.llvmPackages_15.clang;
> +      clang = buildPackages.llvmPackages_16.clang;

Would it make sense to just use the defaults now, and assume we're going to keep LLVM at a reasonable version from now on?
