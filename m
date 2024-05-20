From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klee: make llvmPackages and uclibc overridable
Date: Mon, 20 May 2024 21:09:21 +0000
Message-ID: <304204.rc1607294375@nixpkgs.nixlore.dev>
In-Reply-To: <304204.patch.bc9fffbb3b62@nixpkgs.nixlore.dev>
References: <304204@nixpkgs.nixlore.dev> <304204.patch.bc9fffbb3b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304204#discussion_r1607294375
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -14,6 +12,27 @@
>  , gtest
>  , lit
>  
> +# The chosen version of LLVM.
> +, chosenLLVMPackages ? let

Probably should put this in a let block.
