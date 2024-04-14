From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: use common llvm
Date: Sun, 14 Apr 2024 01:54:09 +0000
Message-ID: <303521.rc1564379867@nixpkgs.nixlore.dev>
In-Reply-To: <303521.rc1564069215@nixpkgs.nixlore.dev>
References: <303521@nixpkgs.nixlore.dev> <303521.rc1564069215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303521#discussion_r1564379867
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/clang/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/git/clang/gnu-install-dirs.patch
> @@ -1,71 +1,137 @@
> [...]
> -           COMPONENT ${lib}
> -           ${export_to_clangtargets}
> --          LIBRARY DESTINATION lib${LLVM_LIBDIR_SUFFIX}
> --          ARCHIVE DESTINATION lib${LLVM_LIBDIR_SUFFIX}
> -+          LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
> -+          ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
> -           RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}")
> +diff --git a/CMakeLists.txt b/CMakeLists.txt

> `Updated 0 paths from 90acbde62641`

I guess that means it's good?

Edit: I was in the wrong branch.
