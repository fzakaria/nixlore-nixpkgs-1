From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.llvmPackages: document adding a patch
Date: Thu, 24 Apr 2025 11:13:02 +0000
Message-ID: <400854.rc2058139726@nixpkgs.nixlore.dev>
In-Reply-To: <400854.patch.cd0972d3eee4@nixpkgs.nixlore.dev>
References: <400854@nixpkgs.nixlore.dev> <400854.patch.cd0972d3eee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400854#discussion_r2058139726
X-GitHub-Login: alyssais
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

`>` is quote syntax. These are not quotes.
