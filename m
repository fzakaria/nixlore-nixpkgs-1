From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 20 Mar 2025 16:07:28 +0000
Message-ID: <391520.rc2005987984@nixpkgs.nixlore.dev>
In-Reply-To: <391520.patch.b5fe6bf69d99@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.patch.b5fe6bf69d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2005987984
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/default-grammars.json b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tree-sitter-langs/default-grammars.json
> @@ -1,33 +1,54 @@
>  [
>    "tree-sitter-bash",
> +  "tree-sitter-beancount",

The updates in this file should belong to a different commit.
