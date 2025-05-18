From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pluginupdate.py: GITHUB_API_TOKEN -> GITHUB_TOKEN; nvim-treesitter/update.py: source from nurr; vimPlugins.nvim-treesitter: update grammars
Date: Sun, 18 May 2025 05:52:07 +0000
Message-ID: <405955.c2888788803@nixpkgs.nixlore.dev>
In-Reply-To: <405955@nixpkgs.nixlore.dev>
References: <405955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405955#issuecomment-2888788803
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got a few throwing this atm
>
> ```shell
> > src/scanner.c:4:10: fatal error: 'tree_sitter/parser.h' file not found
>        >     4 | #include <tree_sitter/parser.h>
>        >       |          ^~~~~~~~~~~~~~~~~~~~~~
>        > 1 error generated.
> ``
> ```
Ah, wasn't generating the `generate = true` in the updater.
