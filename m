From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Tue, 02 Jul 2024 02:34:48 +0000
Message-ID: <323927.rc1661737878@nixpkgs.nixlore.dev>
In-Reply-To: <323927.r2152541122@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.r2152541122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1661737878
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grep-ast/default.nix b/pkgs/development/python-modules/grep-ast/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    tree-sitter-languages
> +    pathspec
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A tool to grep through the AST of a source file";

```suggestion
    description = "Tool to grep through the AST of a source file";
```

is this a CLI?
