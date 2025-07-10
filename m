From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gccNGPackages: init
Date: Thu, 10 Jul 2025 20:39:18 +0000
Message-ID: <414299.rc2198680924@nixpkgs.nixlore.dev>
In-Reply-To: <414299.rc2191031795@nixpkgs.nixlore.dev>
References: <414299@nixpkgs.nixlore.dev> <414299.rc2191031795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414299#discussion_r2198680924
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
> @@ -0,0 +1,246 @@
> [...]
> +    #  - https://gcc.gnu.org/pipermail/gcc-patches/2021-August/577639.html
> +    #  - https://gcc.gnu.org/pipermail/gcc-patches/2021-August/577640.html
> +    #  - https://gcc.gnu.org/pipermail/gcc-patches/2021-August/577638.html
> +    #
> +    # In Git: https://github.com/Ericson2314/gcc/tree/prog-target-14
> +    #
> +    # This is all 3 commits squashed.
> +    (getVersionFile "gcc/find-prefixed-progs.patch")

Do I just need to squash your fixup patches commit with the init commit?
