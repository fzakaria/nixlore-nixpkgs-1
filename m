From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNodePackage: enable strictDeps, unbreak some packages on Darwin
Date: Mon, 31 Mar 2025 15:11:17 +0000
Message-ID: <362151.c2766548671@nixpkgs.nixlore.dev>
In-Reply-To: <362151@nixpkgs.nixlore.dev>
References: <362151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362151#issuecomment-2766548671
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 362151 --skip-package emojione --skip-package elmPackages.elm-pages --skip-package cantor --skip-package elmPackages.elm-coverage --skip-package sage --skip-package sageWithDoc --skip-package sagelib --skip-package elmPackages.elm-verify-examples`

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- discourse
- discourseAllPlugins

  :x: 5 packages failed to build:

- joplin
- labplot
- libsForQt5.cantor (plasma5Packages.cantor)
- mx-puppet-discord
- postcss-cli

  :white_check_mark: 100 packages built:

- akkoma-fe
- apostrophe
- base16-builder
- bat-extras.prettybat
- commitlint
- create-cycle-app
- csslint
- devmode
- elmPackages.create-elm-app
- elmPackages.elm-analyse
- elmPackages.elm-doc-preview
- elmPackages.elm-git-install
- elmPackages.elm-graphql
- elmPackages.elm-language-server
- elmPackages.elm-live
- elmPackages.elm-optimize-level-2
- elmPackages.elm-spa
- elmPackages.elm-upgrade
- elmPackages.elm-xref
- emanote (haskellPackages.emanote)
- emanote.data (haskellPackages.emanote.data)
- emanote.doc (haskellPackages.emanote.doc)
- ethercalc
- fast-cli
- haskellPackages.tailwind
- haskellPackages.tailwind.doc
- homepage-dashboard
- image_optim
- imapnotify
- invoiceplane
- linkchecker
- linkchecker.dist
- marktext
- mastodon-bot
- matrix-appservice-irc
- mediagoblin
- mediagoblin.dist
- mpvScripts.mpv-cheatsheet
- nemo-preview
- node2nix
- pscid
- pulp
- purescript-psa
- scap-security-guide
- sieve-editor-gui
- sloc
- styx
- styx.lib
- styx.themes
- tests.writers.bin.js
- tests.writers.simple.js
- uppy-companion
- vimPlugins.coc-cmake
- vimPlugins.coc-docker
- vimPlugins.coc-emmet
- vimPlugins.coc-eslint
- vimPlugins.coc-explorer
- vimPlugins.coc-flutter
- vimPlugins.coc-git
- vimPlugins.coc-go
- vimPlugins.coc-haxe
- vimPlugins.coc-highlight
- vimPlugins.coc-html
- vimPlugins.coc-java
- vimPlugins.coc-jest
- vimPlugins.coc-json
- vimPlugins.coc-lists
- vimPlugins.coc-ltex
- vimPlugins.coc-markdownlint
- vimPlugins.coc-nginx
- vimPlugins.coc-pairs
- vimPlugins.coc-prettier
- vimPlugins.coc-r-lsp
- vimPlugins.coc-rls
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-sh
- vimPlugins.coc-smartf
- vimPlugins.coc-snippets
- vimPlugins.coc-solargraph
- vimPlugins.coc-spell-checker
- vimPlugins.coc-sqlfluff
- vimPlugins.coc-stylelint
- vimPlugins.coc-sumneko-lua
- vimPlugins.coc-tabnine
- vimPlugins.coc-texlab
- vimPlugins.coc-tsserver
- vimPlugins.coc-ultisnips
- vimPlugins.coc-vetur
- vimPlugins.coc-vimlsp
- vimPlugins.coc-vimtex
- vimPlugins.coc-wxml
- vimPlugins.coc-yaml
- vimPlugins.coc-yank
- wasm-strip
- wasm-text-gen
- wast-refmt
- webassemblyjs-cli
- webassemblyjs-repl
- wring
- xreader

---
### `x86_64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- joplin
- mediagoblin
- mediagoblin.dist

  :x: 2 packages failed to build:

- invoiceplane
- postcss-cli

  :white_check_mark: 87 packages built:

- akkoma-fe
- base16-builder
- bat-extras.prettybat
- commitlint
- create-cycle-app
- csslint
- devmode
- elmPackages.create-elm-app
- elmPackages.elm-analyse
- elmPackages.elm-doc-preview
- elmPackages.elm-git-install
- elmPackages.elm-graphql
- elmPackages.elm-language-server
- elmPackages.elm-live
- elmPackages.elm-optimize-level-2
- elmPackages.elm-spa
- elmPackages.elm-upgrade
- elmPackages.elm-xref
- ethercalc
- haskellPackages.tailwind
- haskellPackages.tailwind.doc
- homepage-dashboard
- image_optim
- imapnotify
- linkchecker
- linkchecker.dist
- mastodon-bot
- mpvScripts.mpv-cheatsheet
- mx-puppet-discord
- node2nix
- pscid
- pulp
- purescript-psa
- sloc
- styx
- styx.lib
- styx.themes
- tests.writers.bin.js
- tests.writers.simple.js
- uppy-companion
- vimPlugins.coc-cmake
- vimPlugins.coc-docker
- vimPlugins.coc-emmet
- vimPlugins.coc-eslint
- vimPlugins.coc-explorer
- vimPlugins.coc-flutter
- vimPlugins.coc-git
- vimPlugins.coc-go
- vimPlugins.coc-haxe
- vimPlugins.coc-highlight
- vimPlugins.coc-html
- vimPlugins.coc-java
- vimPlugins.coc-jest
- vimPlugins.coc-json
- vimPlugins.coc-lists
- vimPlugins.coc-ltex
- vimPlugins.coc-markdownlint
- vimPlugins.coc-nginx
- vimPlugins.coc-pairs
- vimPlugins.coc-prettier
- vimPlugins.coc-r-lsp
- vimPlugins.coc-rls
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-sh
- vimPlugins.coc-smartf
- vimPlugins.coc-snippets
- vimPlugins.coc-solargraph
- vimPlugins.coc-spell-checker
- vimPlugins.coc-sqlfluff
- vimPlugins.coc-stylelint
- vimPlugins.coc-sumneko-lua
- vimPlugins.coc-tabnine
- vimPlugins.coc-texlab
- vimPlugins.coc-tsserver
- vimPlugins.coc-ultisnips
- vimPlugins.coc-vetur
- vimPlugins.coc-vimlsp
- vimPlugins.coc-vimtex
- vimPlugins.coc-wxml
- vimPlugins.coc-yaml
- vimPlugins.coc-yank
- wasm-strip
- wasm-text-gen
- wast-refmt
- webassemblyjs-cli
- webassemblyjs-repl
- wring

---
### `aarch64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- joplin
- mediagoblin
- mediagoblin.dist

  :x: 1 package failed to build:

- postcss-cli

  :white_check_mark: 91 packages built:

- akkoma-fe
- base16-builder
- bat-extras.prettybat
- commitlint
- create-cycle-app
- csslint
- devmode
- elmPackages.create-elm-app
- elmPackages.elm-analyse
- elmPackages.elm-doc-preview
- elmPackages.elm-git-install
- elmPackages.elm-graphql
- elmPackages.elm-language-server
- elmPackages.elm-live
- elmPackages.elm-optimize-level-2
- elmPackages.elm-spa
- elmPackages.elm-upgrade
- elmPackages.elm-xref
- emanote (haskellPackages.emanote)
- emanote.data (haskellPackages.emanote.data)
- emanote.doc (haskellPackages.emanote.doc)
- ethercalc
- haskellPackages.tailwind
- haskellPackages.tailwind.doc
- homepage-dashboard
- image_optim
- imapnotify
- invoiceplane
- linkchecker
- linkchecker.dist
- mastodon-bot
- mpvScripts.mpv-cheatsheet
- mx-puppet-discord
- node2nix
- pscid
- pulp
- purescript-psa
- sloc
- styx
- styx.lib
- styx.themes
- tests.writers.bin.js
- tests.writers.simple.js
- uppy-companion
- vimPlugins.coc-cmake
- vimPlugins.coc-docker
- vimPlugins.coc-emmet
- vimPlugins.coc-eslint
- vimPlugins.coc-explorer
- vimPlugins.coc-flutter
- vimPlugins.coc-git
- vimPlugins.coc-go
- vimPlugins.coc-haxe
- vimPlugins.coc-highlight
- vimPlugins.coc-html
- vimPlugins.coc-java
- vimPlugins.coc-jest
- vimPlugins.coc-json
- vimPlugins.coc-lists
- vimPlugins.coc-ltex
- vimPlugins.coc-markdownlint
- vimPlugins.coc-nginx
- vimPlugins.coc-pairs
- vimPlugins.coc-prettier
- vimPlugins.coc-r-lsp
- vimPlugins.coc-rls
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-sh
- vimPlugins.coc-smartf
- vimPlugins.coc-snippets
- vimPlugins.coc-solargraph
- vimPlugins.coc-spell-checker
- vimPlugins.coc-sqlfluff
- vimPlugins.coc-stylelint
- vimPlugins.coc-sumneko-lua
- vimPlugins.coc-tabnine
- vimPlugins.coc-texlab
- vimPlugins.coc-tsserver
- vimPlugins.coc-ultisnips
- vimPlugins.coc-vetur
- vimPlugins.coc-vimlsp
- vimPlugins.coc-vimtex
- vimPlugins.coc-wxml
- vimPlugins.coc-yaml
- vimPlugins.coc-yank
- wasm-strip
- wasm-text-gen
- wast-refmt
- webassemblyjs-cli
- webassemblyjs-repl
- wring
