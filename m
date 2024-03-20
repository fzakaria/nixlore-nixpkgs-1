From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Wed, 20 Mar 2024 03:08:28 +0000
Message-ID: <296284.rc1531466064@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1531288714@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1531288714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1531466064
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch
> @@ -0,0 +1,22 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt

~looking~ skimming over the others:
```console
$ fd gnu pkgs/development/compilers/llvm/18
pkgs/development/compilers/llvm/18/clang/gnu-install-dirs.patch
pkgs/development/compilers/llvm/18/compiler-rt/gnu-install-dirs.patch
pkgs/development/compilers/llvm/18/lld/gnu-install-dirs.patch
pkgs/development/compilers/llvm/18/llvm/gnu-install-dirs-polly.patch
pkgs/development/compilers/llvm/18/llvm/gnu-install-dirs.patch
pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch
```
it looks like all can be removed except for `*/18/llvm/gnu-install-dirs*.patch` which seems to do much more than the other patches.
