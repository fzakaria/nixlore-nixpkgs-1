From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 20 Mar 2025 17:22:25 +0000
Message-ID: <391520.rc2006122162@nixpkgs.nixlore.dev>
In-Reply-To: <391520.rc2005981333@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.rc2005981333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2006122162
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
> @@ -55,6 +56,8 @@ let
>      "ruby-tree-sitter.old"
>      # this is the (unmaintained) rust language bindings, tree-sitter-rust is the grammar
>      "rust-tree-sitter"
> +    # this is the kotlin language bindings, tree-sitter-kotlin is the grammar
> +    "kotlin-tree-sitter"

> I don't want to rebase now because it will make the MR less readable.

I disagree, it makes it easier to review if you have atomic commits (and fixups, see `git commit --fixup` and `git rebase --autosquash`).
