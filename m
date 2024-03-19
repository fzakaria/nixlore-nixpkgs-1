From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Tue, 19 Mar 2024 14:12:18 +0000
Message-ID: <296284.rc1530453488@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1530310344@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1530310344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1530453488
X-GitHub-Login: RossComputerGuy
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

Fixed
