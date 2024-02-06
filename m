From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update to latest
Date: Tue, 06 Feb 2024 14:06:42 +0000
Message-ID: <286746.c1929749486@nixpkgs.nixlore.dev>
In-Reply-To: <286746@nixpkgs.nixlore.dev>
References: <286746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286746#issuecomment-1929749486
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2 packages marked as broken and skipped:
emanote emanote.data

5 packages failed to build:
code-server discourse discourseAllPlugins lv_img_conv sharedown

46 packages built:
authentik balena-cli bat-extras.prettybat commitlint concurrently create-cycle-app documenso emacsPackages.lsp-bridge fast-cli geph.gui joplin kiwitalk lemmy-ui lighthouse mastodon-bot mpvScripts.mpv-cheatsheet node2nix nodehun openvscode-server pgrok pgrok.server postcss-cli pot pscid pulp pyright shout theLoungePlugins.plugins.closepms theLoungePlugins.plugins.giphy theLoungePlugins.themes.flat-blue theLoungePlugins.themes.flat-dark uppy-companion vesktop vimPlugins.coc-clangd vimPlugins.coc-markdownlint vimPlugins.coc-metals vimPlugins.coc-pyright vimPlugins.coc-rust-analyzer vimPlugins.coc-sh vimPlugins.coc-stylelint vimPlugins.coc-vetur vscode-extensions.ms-python.vscode-pylance vscode-extensions.rust-lang.rust-analyzer wasm-text-gen wrangler youtube-music
```
The failures seems to be the same on master
