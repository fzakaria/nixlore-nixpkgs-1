From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 19 Jun 2024 13:53:38 +0000
Message-ID: <320783.rc1646252302@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1644484201@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1644484201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1646252302
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +      meta = {
> +        description = "Python bindings for ${langIdent} tree-sitter grammar";
> +        maintainers = with lib.maintainers; [ a-jay98 adfaure mightyiam stepbrobd ];
> +        license = lib.licenses.mit;
> +      };
> +    };
> +in
> +# TODO pkgset or flattened?

We changed our minds. We saw at least two package sets nested in `python3Packages`. We saw `bootstrap` and `qt6`. And this one is literally mapped from an existing package set (`tree-sitter.builtGrammars`) so it seems appropriate.
