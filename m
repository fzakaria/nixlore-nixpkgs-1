From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Tue, 27 May 2025 11:36:52 +0000
Message-ID: <409007.rc2108951415@nixpkgs.nixlore.dev>
In-Reply-To: <409007.rc2108892447@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev> <409007.rc2108892447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#discussion_r2108951415
X-GitHub-Login: pcboy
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

I believe this is the corresponding deploy: https://github.com/DerekStride/tree-sitter-sql/commit/8a4578bd200fd1ed73e8cbecbe3c5053a4bcf2f8

Based on https://github.com/DerekStride/tree-sitter-sql/commits/gh-pages

So I can at least target this commit for the correct gh-pages.
