From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Doc/importNpmLock: general improvements
Date: Fri, 06 Sep 2024 09:02:30 +0000
Message-ID: <340019.rc1746758678@nixpkgs.nixlore.dev>
In-Reply-To: <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
References: <340019@nixpkgs.nixlore.dev> <340019.patch.19c2107c4576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340019#discussion_r1746758678
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -286,6 +298,28 @@ buildNpmPackage {
> [...]
> +
> +- `pkgs.fetchurl` for `http(s)` dependencies
> +- `builtins.fetchGit` for `git` dependencies
> +
> +It is possible to provide additional arguments as needed:
> +
> +```nix
> +  # ... omited for clarity

No, please make a self-contained example. We must expect those will be viewed completely out of context, and most often people don't even read the prose but just copy things around. Providing context for where this piece belongs is therefore quite important to aid understanding.
