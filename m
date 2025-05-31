From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Sat, 31 May 2025 14:19:32 +0000
Message-ID: <409007.rc2117894323@nixpkgs.nixlore.dev>
In-Reply-To: <409007.rc2108892447@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev> <409007.rc2108892447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#discussion_r2117894323
X-GitHub-Login: adamcstephens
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

Are we not able to use the in-tree tree-sitter-sql instead of this fetchurl? https://github.com/NixOS/nixpkgs/blob/96ec055edbe5ee227f28cdbc3f1ddf1df5965102/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-sql.json
