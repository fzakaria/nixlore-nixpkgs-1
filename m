From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13: build from filtered monorepoSrc
Date: Fri, 11 Oct 2024 15:54:38 +0000
Message-ID: <347887.rc1797149636@nixpkgs.nixlore.dev>
In-Reply-To: <347887.patch.db577879ecd9@nixpkgs.nixlore.dev>
References: <347887@nixpkgs.nixlore.dev> <347887.patch.db577879ecd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347887#discussion_r1797149636
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -77,11 +77,15 @@ let
>  
>    pname = "llvm";
>  
> +  # TODO: simplify versionAtLeast … 14 condition

is this `TODO` about merging the `cmake` and `third-party` optionals when you make your `src`/`fetchurl` changes (since we'll be eating a rebuild then anyways)? 🙂
