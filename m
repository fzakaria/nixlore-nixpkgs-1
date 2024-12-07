From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Sat, 07 Dec 2024 13:53:54 +0000
Message-ID: <320783.rc1874460175@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1874121003@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1874121003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1874460175
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -60,6 +60,7 @@ let
>            src = grammar.src or (fetchGrammar grammar);
>            location = grammar.location or null;
>            generate = grammar.generate or false;
> +          isBroken = builtins.hasAttr "isBroken" grammar && grammar.isBroken || false;

Addressed. The changes will be pushed shortly.
