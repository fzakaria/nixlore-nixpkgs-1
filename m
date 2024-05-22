From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-06-12
Date: Wed, 22 May 2024 00:55:57 +0000
Message-ID: <304141.rc1609129396@nixpkgs.nixlore.dev>
In-Reply-To: <304141.rc1609097574@nixpkgs.nixlore.dev>
References: <304141@nixpkgs.nixlore.dev> <304141.rc1609097574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304141#discussion_r1609129396
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/clang/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/git/clang/gnu-install-dirs.patch
> @@ -1,5 +1,5 @@
>  diff --git a/cmake/modules/AddClang.cmake b/cmake/modules/AddClang.cmake

Installs some of clang's components right instead of how they do it upstream.
