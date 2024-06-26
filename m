From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 26 Jun 2024 07:54:09 +0000
Message-ID: <320783.rc1654319962@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1653078364@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1653078364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1654319962
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-make.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-make.json
> @@ -1,7 +1,7 @@
>  {
>    "url": "https://github.com/alemuller/tree-sitter-make",
>    "rev": "a4b9187417d6be349ee5fd4b6e77b4172c6827dd",
> -  "date": "2021-12-16T17:14:17+00:00",
> +  "date": "2021-12-16T17:14:17Z",

ISO 8601 gives you the option to use either `Z` or `+00:00`, so both are the same timestamp but it's still odd that it changed.
