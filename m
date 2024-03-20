From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Wed, 20 Mar 2024 03:32:45 +0000
Message-ID: <296284.rc1531475560@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1531288714@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1531288714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1531475560
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch
> @@ -0,0 +1,22 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt

it might be fine to remove. it looks the the base of this patch came in at:
`pkgs/development/compilers/llvm/15/clang/gnu-install-dirs.patch`

and i'd guess that the code around it got removed but the patch was modified to add it back and it probably is not required.
