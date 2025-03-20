From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 20 Mar 2025 16:08:16 +0000
Message-ID: <391520.rc2005989583@nixpkgs.nixlore.dev>
In-Reply-To: <391520.patch.727a4e2f1e4e@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.patch.727a4e2f1e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2005989583
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/update-defaults.py
> @@ -55,7 +61,7 @@ def build_attr(nixpkgs, attr: str) -> str:
>  
>  if __name__ == "__main__":
>      cwd = dirname(abspath(__file__))
> -    nixpkgs = abspath(join(cwd, "../../../../../.."))
> +    nixpkgs = abspath(join(cwd, "../../../../../../.."))

Seems unrelated to this commit.
