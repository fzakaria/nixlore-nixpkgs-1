From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.tree-sitter_0_21: remove from propagated dependencies
Date: Wed, 07 Aug 2024 05:52:51 +0000
Message-ID: <332747.c2272671770@nixpkgs.nixlore.dev>
In-Reply-To: <332747@nixpkgs.nixlore.dev>
References: <332747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332747#issuecomment-2272671770
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 332747` at a930fa80 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python311Packages.grep-ast
- python311Packages.tree-sitter-languages
- python312Packages.grep-ast
- python312Packages.tree-sitter-languages

  2 packages failed to build:

- browsr
- textual-paint

  27 packages built successfully:

- autotools-language-server
- dooit
- frogmouth
- memray
- oterm
- python311Packages.graphrag
- python311Packages.lsp-tree-sitter
- python311Packages.manifestoo
- python311Packages.pytest-textual-snapshot
- python311Packages.textual
- python311Packages.textual-dev
- python311Packages.textual-universal-directorytree
- python311Packages.tree-sitter_0_21
- python312Packages.graphrag
- python312Packages.lsp-tree-sitter
- python312Packages.manifestoo
- python312Packages.pytest-textual-snapshot
- python312Packages.textual
- python312Packages.textual-dev
- python312Packages.textual-universal-directorytree
- python312Packages.tree-sitter_0_21
- rich-cli
- smassh
- tftui
- toolong
- upiano
- wsrepl

--------

Result of `nixpkgs-review pr 332747` at a930fa80 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python311Packages.grep-ast
- python311Packages.tree-sitter-languages
- python312Packages.grep-ast
- python312Packages.tree-sitter-languages

  15 packages failed to build:

- browsr
- frogmouth
- oterm
- python312Packages.graphrag
- python312Packages.manifestoo
- python312Packages.pytest-textual-snapshot
- python312Packages.textual
- python312Packages.textual-dev
- python312Packages.textual-universal-directorytree
- python312Packages.tree-sitter_0_21
- rich-cli
- textual-paint
- tftui
- upiano
- wsrepl

  13 packages built successfully:

- autotools-language-server
- dooit
- python311Packages.graphrag
- python311Packages.lsp-tree-sitter
- python311Packages.manifestoo
- python311Packages.pytest-textual-snapshot
- python311Packages.textual
- python311Packages.textual-dev
- python311Packages.textual-universal-directorytree
- python311Packages.tree-sitter_0_21
- python312Packages.lsp-tree-sitter
- smassh
- toolong
