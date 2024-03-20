From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Wed, 20 Mar 2024 03:03:59 +0000
Message-ID: <296284.rc1531464514@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1531288714@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1531288714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1531464514
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch
> @@ -0,0 +1,22 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt

Oh, interesting. Well, it built fine without the patch so it must be okay to remove then.
