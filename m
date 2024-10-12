From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13: build from filtered monorepoSrc
Date: Sat, 12 Oct 2024 15:54:54 +0000
Message-ID: <347887.rc1797722966@nixpkgs.nixlore.dev>
In-Reply-To: <347887.rc1797149636@nixpkgs.nixlore.dev>
References: <347887@nixpkgs.nixlore.dev> <347887.rc1797149636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347887#discussion_r1797722966
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -77,11 +77,15 @@ let
>  
>    pname = "llvm";
>  
> +  # TODO: simplify versionAtLeast … 14 condition

Yes, exactly. I'll bundle this with some complete LLVM rebuild. This change could just be merged into master.
