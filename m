From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gccNGPackages: Rework threading model patch based on feedback on IRC
Date: Mon, 14 Jul 2025 01:46:04 +0000
Message-ID: <424918.rc2203689988@nixpkgs.nixlore.dev>
In-Reply-To: <424918.patch.1840d4dbf07f@nixpkgs.nixlore.dev>
References: <424918@nixpkgs.nixlore.dev> <424918.patch.1840d4dbf07f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424918#discussion_r2203689988
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
> @@ -51,21 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # In Git: https://github.com/Ericson2314/gcc/tree/prog-target-15
>      (getVersionFile "gcc/0001-find_a_program-First-search-with-machine-prefix.patch")
>      (getVersionFile "gcc/0002-driver-for_each_pass-Pass-to-callback-whether-dir-is.patch")
>      (getVersionFile "gcc/0003-find_a_program-Only-search-for-prefixed-paths-in-und.patch")
>  
> -    # Submitted: https://inbox.sourceware.org/gcc-patches/20210818203840.1550133-1-John.Ericson@Obsidian.Systems/T/#t
> -    # In Git: https://github.com/Ericson2314/gcc/tree/libgcc-custom-threading-model-15
> -    (getVersionFile "gcc/custom-threading-model.patch")

Why do we drop the patch here?
