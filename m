From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oterm (collateral damage of `textual` being now marked as broken)
Date: Fri, 25 Jul 2025 17:25:35 +0000
Message-ID: <425335.c3119614976@nixpkgs.nixlore.dev>
In-Reply-To: <425335@nixpkgs.nixlore.dev>
References: <425335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425335#issuecomment-3119614976
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtomvan Changes on your https://github.com/dtomvan/nixpkgs/tree/textual-unbreak+grammars branch looks good to me at first sight, but I'm not sure how the top-level tree-sitter (`pkgs/development/tools/parsing/tree-sitter`) is related to the textual breakage. AFAIK the ecosystem around `python3Packages.tree-sitter` doesn't depend on `tree-sitter`, but I haven't done research on it now, this is from past experience. I can't test it now, hopefully on Sunday

I encourage you to make a PR, it's a long time until  `python3Packages.pygments` and `python3Packages.textual` bumps land in master. Thanks for all the effort you and others have put into it!
