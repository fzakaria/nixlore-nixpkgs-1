From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: llvm-ffi switch to LLVM-16
Date: Thu, 04 Jan 2024 10:10:04 +0000
Message-ID: <262690.rc1441564925@nixpkgs.nixlore.dev>
In-Reply-To: <262690.rc1382353158@nixpkgs.nixlore.dev>
References: <262690@nixpkgs.nixlore.dev> <262690.rc1382353158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262690#discussion_r1441564925
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2657,7 +2657,7 @@ self: super: {
>    tomland = doJailbreak super.tomland;
>  
>    llvm-ffi = super.llvm-ffi.override {
> -    LLVM = pkgs.llvmPackages_13.libllvm;
> +    LLVM = pkgs.llvmPackages_16.libllvm;

@thielema can we add you as a maintainer for `llvm-ffi`? Then you'd be notified in the future if the package breaks.
