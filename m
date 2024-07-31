From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grep-ast: init at 0.3.3
Date: Wed, 31 Jul 2024 20:38:40 +0000
Message-ID: <331173.rc1699078317@nixpkgs.nixlore.dev>
In-Reply-To: <331173.patch.ebf0719c6599@nixpkgs.nixlore.dev>
References: <331173@nixpkgs.nixlore.dev> <331173.patch.ebf0719c6599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331173#discussion_r1699078317
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grep-ast/default.nix b/pkgs/development/python-modules/grep-ast/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    pathspec
> +    tree-sitter-languages
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/paul-gauthier/grep-ast";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.greg ];

```suggestion
    maintainers = with lib.maintainers; [ greg ];
```
