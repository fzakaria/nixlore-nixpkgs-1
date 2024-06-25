From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Tue, 25 Jun 2024 15:40:36 +0000
Message-ID: <320783.rc1653078364@nixpkgs.nixlore.dev>
In-Reply-To: <320783.r2139084198@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.r2139084198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1653078364
X-GitHub-Login: Janik-Haag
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

I wonder what happened here, in `tree-sitter-scss.json` and in `tree-sitter-smithy.json`. Seems like there shouldn't be any change there. Also, the shortening of `+00:00` to `Z` seems odd, might that be something related to the locals of the person that ran the update script?
