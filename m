From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc902: remove at 9.0.2
Date: Fri, 05 Sep 2025 12:13:00 +0000
Message-ID: <381265.rc2324931789@nixpkgs.nixlore.dev>
In-Reply-To: <381265@nixpkgs.nixlore.dev>
References: <381265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381265#discussion_r2324931789
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -289,6 +289,8 @@
>  - `renovate` was updated to v39. See the [upstream release notes](https://docs.renovatebot.com/release-notes-for-major-versions/#version-39) for breaking changes.
>    Like upstream's docker images, renovate now runs on NodeJS 22.
>  
> +- GHC 9.0.2 and its corresponding package set have been removed from nixpkgs.

nit:

```suggestion
- GHC 9.0.2 and its corresponding package set have been removed from Nixpkgs.
```
