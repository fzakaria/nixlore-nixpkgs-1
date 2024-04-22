From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: Fix FreeBSD build
Date: Mon, 22 Apr 2024 15:35:35 +0000
Message-ID: <306027.rc1574971006@nixpkgs.nixlore.dev>
In-Reply-To: <306027.rc1574950090@nixpkgs.nixlore.dev>
References: <306027@nixpkgs.nixlore.dev> <306027.rc1574950090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306027#discussion_r1574971006
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -124,6 +124,7 @@ stdenv.mkDerivation (rec {
>    # libc++.so.1 and libc++abi.so or the external cxxabi. ld-wrapper doesn't
>    # support linker scripts so the external cxxabi needs to be symlinked in

thanks for the comment.
