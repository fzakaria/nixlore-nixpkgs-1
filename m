From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunodo-cli: init at 0.10.3
Date: Wed, 20 Dec 2023 20:48:25 +0000
Message-ID: <275674.c1865119355@nixpkgs.nixlore.dev>
In-Reply-To: <275674@nixpkgs.nixlore.dev>
References: <275674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275674#issuecomment-1865119355
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 275674` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- emanote
- emanote.data

  10 packages failed to build:

- discourse
- discourseAllPlugins
- geph.gui
- joplin
- lv_img_conv
- openvscode-server
- pot
- sharedown
- teck-programmer
- vscode-extensions.rust-lang.rust-analyzer

  53 packages built:

- akkoma-frontends.akkoma-fe
- balena-cli
- bat-extras.prettybat
- commitlint
- concurrently
- create-cycle-app
- documenso
- elmPackages.elm-doc-preview
- elmPackages.elm-pages
- elmPackages.elm-spa
- emacsPackages.lsp-bridge
- emojione
- fast-cli
- graphite-cli
- homepage-dashboard
- image_optim
- lemmy-ui
- lessc
- lighthouse
- matrix-appservice-irc
- mx-puppet-discord
- nodehun
- pgrok
- pgrok.server
- pm2
- postcss-cli
- pscid
- pulp
- pyright
- styx
- styx.lib
- styx.themes
- sunodo-cli
- theLoungePlugins.plugins.closepms
- theLoungePlugins.plugins.giphy
- theLoungePlugins.themes.flat-blue
- theLoungePlugins.themes.flat-dark
- uppy-companion
- vesktop
- vimPlugins.coc-clangd
- vimPlugins.coc-go
- vimPlugins.coc-markdownlint
- vimPlugins.coc-metals
- vimPlugins.coc-pyright
- vimPlugins.coc-sh
- vimPlugins.coc-stylelint
- vimPlugins.coc-tslint
- vimPlugins.coc-tsserver
- vimPlugins.coc-vetur
- vscode-extensions.ms-python.vscode-pylance
- wasm-text-gen
- wrangler
- youtube-music

It breaks too many packages, I will try to manually edit `node-packages.nix` leaving only additions and not removals/edits.
