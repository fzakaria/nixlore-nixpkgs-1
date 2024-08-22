From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_19: fix building libclc, add aliases
Date: Thu, 22 Aug 2024 09:24:35 +0000
Message-ID: <336465.rc1726690156@nixpkgs.nixlore.dev>
In-Reply-To: <336465@nixpkgs.nixlore.dev>
References: <336465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336465#discussion_r1726690156
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/spirv-llvm-translator/force-llvm-19.patch b/pkgs/development/compilers/spirv-llvm-translator/force-llvm-19.patch
> @@ -0,0 +1,12 @@
> [...]
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -1,7 +1,7 @@
> + cmake_minimum_required(VERSION 3.13.4)
> + 
> + if(NOT DEFINED BASE_LLVM_VERSION)
> +-  set (BASE_LLVM_VERSION 19.0.0)
> ++  set (BASE_LLVM_VERSION 19.1.0)

Can we not set this without a patch, since it checks whether it's already defined?
