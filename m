From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.llvmPackages: document adding a patch
Date: Thu, 24 Apr 2025 11:38:12 +0000
Message-ID: <400854.rc2058181918@nixpkgs.nixlore.dev>
In-Reply-To: <400854.rc2058139726@nixpkgs.nixlore.dev>
References: <400854@nixpkgs.nixlore.dev> <400854.rc2058139726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400854#discussion_r2058181918
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/README.md b/pkgs/development/compilers/llvm/README.md
> @@ -64,6 +64,21 @@
> [...]
>  ## Information on our current patch sets
> 
> +### Adding a patch
> +
> +To add an LLVM patch in the Nixpkgs tree,
> +
> +1. Put the patch in the corresponding directory (`<VERSION>/<PACKAGE>`).
> +   > If you want your patch to apply to clang version 12 (and, optionally, later versions), put it in `./12/clang`.

Yeah, they started out as `[!TIP]` but those don't work in lists. I'll reformat.
