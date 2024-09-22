From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How do I add a new tree sitter grammar
Date: Sun, 22 Sep 2024 17:51:26 +0000
Message-ID: <343758.c2366893419@nixpkgs.nixlore.dev>
In-Reply-To: <343758@nixpkgs.nixlore.dev>
References: <343758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343758#issuecomment-2366893419
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be cool to have more doc on tree-sitter. Would you mind adding a section in e.g., doc/packages/tree-sitter.section.md (create it). 
According to https://github.com/NixOS/nixpkgs/blob/944b2aea7f0a2d7c79f72468106bc5510cbf5101/pkgs/development/tools/parsing/tree-sitter/default.nix#L27 you can
1. update pkgs/development/tools/parsing/tree-sitter/update.nix
2. run `nix-build -A tree-sitter.updater.update-all-grammars`
