From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Tue, 02 Jul 2024 20:19:28 +0000
Message-ID: <323927.rc1663121858@nixpkgs.nixlore.dev>
In-Reply-To: <323927.rc1661737878@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.rc1661737878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1663121858
X-GitHub-Login: taha-yassine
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

The package could be used as a CLI yes
