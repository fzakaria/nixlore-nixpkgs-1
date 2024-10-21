From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-uml: fix build
Date: Mon, 21 Oct 2024 11:18:23 +0000
Message-ID: <350201.rc1808589526@nixpkgs.nixlore.dev>
In-Reply-To: <350201.patch.d9054c25ce56@nixpkgs.nixlore.dev>
References: <350201@nixpkgs.nixlore.dev> <350201.patch.d9054c25ce56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350201#discussion_r1808589526
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -444,6 +444,10 @@ with pkgs;
>  
>    circt = callPackage ../development/compilers/circt { };
>  
> +  clang-uml = callPackage ../by-name/cl/clang-uml/package.nix {
> +    stdenv = clangStdenv;

Why is this change needed?
