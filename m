From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Fix AST of Nix in all markdown files
Date: Wed, 27 Mar 2024 18:42:12 +0000
Message-ID: <299554.rc1541826425@nixpkgs.nixlore.dev>
In-Reply-To: <299554.rc1541797970@nixpkgs.nixlore.dev>
References: <299554@nixpkgs.nixlore.dev> <299554.rc1541797970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299554#discussion_r1541826425
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -557,7 +557,7 @@ Names of files and directories should be in lowercase, with dashes between words
>  
>    ```nix
>    foo {
> -    arg = ...;
> +    arg = "...";

Addressed it with some more manual labor ;)
