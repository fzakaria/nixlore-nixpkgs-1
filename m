From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Tue, 27 May 2025 11:05:39 +0000
Message-ID: <409007.rc2108892447@nixpkgs.nixlore.dev>
In-Reply-To: <409007@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#discussion_r2108892447
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-sql/default.nix b/pkgs/development/python-modules/tree-sitter-sql/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fetchurl,
> +  setuptools,
> +  tree-sitter,
> +  cython,
> +}:
> +let
> +  parsers = fetchurl {
> +    url = "https://github.com/derekstride/tree-sitter-sql/archive/gh-pages.tar.gz";

Questions:
1. Why is this needed?
2. Why is this using the branch reference instead of the tag or a commit id ?
3. Why this cannot be retrieved using `fetchFromGitHub` at line 21 ?
