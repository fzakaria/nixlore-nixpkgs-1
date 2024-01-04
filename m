From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: llvm-ffi switch to LLVM-16
Date: Thu, 04 Jan 2024 10:16:16 +0000
Message-ID: <262690.c1876842284@nixpkgs.nixlore.dev>
In-Reply-To: <262690@nixpkgs.nixlore.dev>
References: <262690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262690#issuecomment-1876842284
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Thu, 4 Jan 2024, sternenseemann wrote:

> @sternenseemann commented on this pull request.
> 
> ____________________________________________________________________________________________________
> 
> In pkgs/development/haskell-modules/configuration-common.nix:
> 
> > @@ -2657,7 +2657,7 @@ self: super: {
>    tomland = doJailbreak super.tomland;
>
>    llvm-ffi = super.llvm-ffi.override {
> -    LLVM = pkgs.llvmPackages_13.libllvm;
> +    LLVM = pkgs.llvmPackages_16.libllvm;
> 
> @thielema can we add you as a maintainer for llvm-ffi?

I urge to!


Can we still have this change for 23.11, where currently llvm-ffi is 
simply broken?
