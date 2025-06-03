From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Tue, 03 Jun 2025 14:45:00 +0000
Message-ID: <409007.rc2124091784@nixpkgs.nixlore.dev>
In-Reply-To: <409007.rc2123456556@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev> <409007.rc2123456556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#discussion_r2124091784
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17707,6 +17707,8 @@ self: super: with self; {
>  
>    tree-sitter-rust = callPackage ../development/python-modules/tree-sitter-rust { };
>  
> +  tree-sitter-sql = callPackage ../development/python-modules/tree-sitter-sql { };

Thanks. I just created a separate PR for tree-sitter-sql: https://github.com/NixOS/nixpkgs/pull/413616  

Also added a comment there with an explanation on the why I'm getting data from the gh-pages. I'm just following the README of the tree-sitter-sql project, they generate some files on CI that they then push to gh-pages, and these .c files are needed during compilation.
