From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Tue, 02 Jul 2024 19:42:00 +0000
Message-ID: <320783.c2204224930@nixpkgs.nixlore.dev>
In-Reply-To: <320783@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#issuecomment-2204224930
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only other alternative to have all those grammars available from Python with the current API (to my knowledge, as of 2024-04-12) would be going around and opening PRs to add a trivial binding like this https://github.com/tree-sitter/tree-sitter-python/tree/71778c2a472ed00a64abf4219544edbf8e4b86d7/bindings/python/tree_sitter_python for every upstream grammar, having them upload it to PyPI, and then packaging that. That does not scale.

Hi, I just want to mention that every recent enough grammar should have the binding, since the official template contains it: https://github.com/tree-sitter/tree-sitter-embedded-template.

So maybe, all (maintained) upstream grammars should at some point contain the binding.
