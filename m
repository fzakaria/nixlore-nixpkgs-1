From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Tue, 19 Mar 2024 12:54:31 +0000
Message-ID: <296284.rc1530310344@nixpkgs.nixlore.dev>
In-Reply-To: <296284.patch.e2a9e8c41268@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.patch.e2a9e8c41268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1530310344
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/clang/default.nix b/pkgs/development/compilers/llvm/git/clang/default.nix
> @@ -71,7 +71,7 @@ let
>        ln -sv $out/bin/clang $out/bin/cpp
>  
>        mkdir -p $lib/lib/clang
> -      mv $lib/lib/${lib.versions.major version} $lib/lib/clang/${lib.versions.major version}
> +      mv $lib/lib/19 $lib/lib/clang/19

I'd actually prefer `lib.versions.major version`, which of course only work for versions like `19.0.0-unstable-2024-03-16`.
