From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Tue, 03 Jun 2025 11:00:00 +0000
Message-ID: <409007.rc2123460935@nixpkgs.nixlore.dev>
In-Reply-To: <409007@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#discussion_r2123460935
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-sql/default.nix b/pkgs/development/python-modules/tree-sitter-sql/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  tree-sitter,
> +  cython,
> +}:
> +let
> +  parsers = fetchurl {
> +    url = "https://github.com/derekstride/tree-sitter-sql/archive/9853b887c5e4309de273922b681cc7bc09e30c78/gh-pages.tar.gz";
> +    sha256 = "sha256-++RN1Pwn/Dl99gSf4eU+8Nlu8FXCQtNzP4F734DA6ak=";
> +  };

Could you explain this a bit in a comment? How is this source tree related to parsers? Especially the usage of the `gh-pages` branch is peculiar.
