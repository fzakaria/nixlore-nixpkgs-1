From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Tue, 03 Jun 2025 15:04:19 +0000
Message-ID: <409007.rc2124160452@nixpkgs.nixlore.dev>
In-Reply-To: <409007.rc2123456556@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev> <409007.rc2123456556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#discussion_r2124160452
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17707,6 +17707,8 @@ self: super: with self; {
>  
>    tree-sitter-rust = callPackage ../development/python-modules/tree-sitter-rust { };
>  
> +  tree-sitter-sql = callPackage ../development/python-modules/tree-sitter-sql { };

Oish I'm sorry, but I meant a separate commit*. I'll review the separate PR anyway and we will continue here afterwards.
