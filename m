From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 23.1.7 -> 23.3.1, bump patches
Date: Thu, 14 Dec 2023 11:44:01 +0000
Message-ID: <274177.rc1426610967@nixpkgs.nixlore.dev>
In-Reply-To: <274177.rc1426559992@nixpkgs.nixlore.dev>
References: <274177@nixpkgs.nixlore.dev> <274177.rc1426559992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274177#discussion_r1426610967
X-GitHub-Login: K900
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

I don't trust us to be able to bump it quickly yet, but let's try.
