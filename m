From: "lxsameer" <lxsameer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add MLIR package to llvm 17
Date: Thu, 22 Feb 2024 10:22:38 +0000
Message-ID: <280572.rc1499010700@nixpkgs.nixlore.dev>
In-Reply-To: <280572.rc1496189470@nixpkgs.nixlore.dev>
References: <280572@nixpkgs.nixlore.dev> <280572.rc1496189470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280572#discussion_r1499010700
X-GitHub-Login: lxsameer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/mlir/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/17/mlir/gnu-install-dirs.patch
> @@ -0,0 +1,15 @@
> [...]
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -32,8 +32,8 @@ if(MLIR_STANDALONE_BUILD)
> +   endif()
> + 
> +   set(CMAKE_LIBRARY_OUTPUT_DIRECTORY
> +-    "${CMAKE_CURRENT_BINARY_DIR}/lib${LLVM_LIBDIR_SUFFIX}")
> +-  set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/bin")

for sure
