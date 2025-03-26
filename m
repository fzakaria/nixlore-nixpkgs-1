From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.10.4 -> 0.11.0
Date: Wed, 26 Mar 2025 15:05:30 +0000
Message-ID: <393390.rc2014388298@nixpkgs.nixlore.dev>
In-Reply-To: <393390.patch.2b876ec04bb8@nixpkgs.nixlore.dev>
References: <393390@nixpkgs.nixlore.dev> <393390.patch.2b876ec04bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393390#discussion_r2014388298
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/treesitter-parsers.nix b/pkgs/by-name/ne/neovim-unwrapped/treesitter-parsers.nix
> @@ -2,27 +2,27 @@
>  
>  {
>    c.src = fetchurl {
> -    url = "https://github.com/tree-sitter/tree-sitter-c/archive/v0.21.3.tar.gz";
> -    hash = "sha256:75a3780df6114cd37496761c4a7c9fd900c78bee3a2707f590d78c0ca3a24368";
> +    url = "https://github.com/tree-sitter/tree-sitter-c/archive/v0.23.4.tar.gz";

Why not 0.23.5?

https://github.com/tree-sitter/tree-sitter-c/releases/tag/v0.23.5
