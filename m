From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How do I add a new tree sitter grammar
Date: Sun, 22 Sep 2024 18:21:24 +0000
Message-ID: <343758.c2366902729@nixpkgs.nixlore.dev>
In-Reply-To: <343758@nixpkgs.nixlore.dev>
References: <343758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343758#issuecomment-2366902729
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you just need to add the repo you are interested in to  pkgs/development/tools/parsing/tree-sitter/update.nix. An easy way to  find out is to see how previous users have done. Look into past PRs, search git log for tree sitter grammar additions and so on
