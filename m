From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update to latest
Date: Sat, 21 Sep 2024 03:19:12 +0000
Message-ID: <343261.c2364975746@nixpkgs.nixlore.dev>
In-Reply-To: <343261@nixpkgs.nixlore.dev>
References: <343261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343261#issuecomment-2364975746
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 343261` at 58157292 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- discourse
- discourseAllPlugins

  28 packages built successfully:

- akkoma-frontends.akkoma-fe
- commitlint
- create-cycle-app
- emanote (haskellPackages.emanote)
- emanote.data (haskellPackages.emanote.data)
- emanote.doc (haskellPackages.emanote.doc)
- emojione
- fast-cli
- gancio
- haskellPackages.tailwind
- haskellPackages.tailwind.doc
- image_optim
- joplin
- lighthouse
- lunarvim
- postcss-cli
- pscid
- shout
- theLoungePlugins.plugins.closepms
- theLoungePlugins.plugins.giphy
- theLoungePlugins.themes.flat-blue
- theLoungePlugins.themes.flat-dark
- uppy-companion
- vimPlugins.coc-explorer
- vimPlugins.coc-metals
- vimPlugins.coc-stylelint
- vimPlugins.coc-tsserver
- vscode-extensions.rust-lang.rust-analyzer

--------

Result of `nixpkgs-review pr 343261` at 58157292 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- joplin
- lighthouse

  22 packages built successfully:

- commitlint
- create-cycle-app
- emanote (haskellPackages.emanote)
- emanote.data (haskellPackages.emanote.data)
- emanote.doc (haskellPackages.emanote.doc)
- haskellPackages.tailwind
- haskellPackages.tailwind.doc
- image_optim
- lunarvim
- postcss-cli
- pscid
- shout
- theLoungePlugins.plugins.closepms
- theLoungePlugins.plugins.giphy
- theLoungePlugins.themes.flat-blue
- theLoungePlugins.themes.flat-dark
- uppy-companion
- vimPlugins.coc-explorer
- vimPlugins.coc-metals
- vimPlugins.coc-stylelint
- vimPlugins.coc-tsserver
- vscode-extensions.rust-lang.rust-analyzer
