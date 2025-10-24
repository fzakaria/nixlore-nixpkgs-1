From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 24 Oct 2025 14:20:51 +0000
Message-ID: <408414.rc2460739329@nixpkgs.nixlore.dev>
In-Reply-To: <408414.patch.6e22720fe708@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.patch.6e22720fe708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2460739329
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/README.md b/pkgs/development/tools/parsing/tree-sitter/grammars/README.md
> @@ -0,0 +1,105 @@
> [...]
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      kimburgess
> +    ];
> +  };
> +}
> +```
> +

Adding a section for updating sources would be good, I think.
`nix-shell maintainers/scripts/update.nix --argstr path tree-sitter-grammars --argstr keep-going true` to update in bulk, `nix-shell maintainers/scripts/update.nix --argstr package tree-sitter-grammars.tree-sitter-${name}` for a specific package.
