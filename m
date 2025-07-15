From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter-markdown: disable automatic updates
Date: Tue, 15 Jul 2025 10:20:34 +0000
Message-ID: <425177.c3073045004@nixpkgs.nixlore.dev>
In-Reply-To: <425177@nixpkgs.nixlore.dev>
References: <425177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425177#issuecomment-3073045004
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A better solution would be to use `fetchPypi` to download it from [here](https://pypi.org/project/tree-sitter-markdown/), but this didn't work for me:
> 
> ```nix
>   src = fetchPypi {
>     pname = "tree-sitter-markdown";
>     version = "0.3.2";
>     hash = "";
>   };
> ```

The correct name is `tree_sitter_markdown`, see https://pypi.org/project/tree-sitter-markdown/#files
