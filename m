From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Fix AST of Nix in all markdown files
Date: Wed, 27 Mar 2024 18:38:04 +0000
Message-ID: <299554.rc1541813090@nixpkgs.nixlore.dev>
In-Reply-To: <299554.rc1541797970@nixpkgs.nixlore.dev>
References: <299554@nixpkgs.nixlore.dev> <299554.rc1541797970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299554#discussion_r1541813090
X-GitHub-Login: drupol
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

I had the same feedback. What's the best way to address it?
