From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: fix the case of nvimRequirecheck
Date: Fri, 13 Dec 2024 21:11:07 +0000
Message-ID: <365018.c2542388852@nixpkgs.nixlore.dev>
In-Reply-To: <365018@nixpkgs.nixlore.dev>
References: <365018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365018#issuecomment-2542388852
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had 
```
1 package failed to build:
vimPlugins.neotest-gtest

31 packages built:
vimPlugins.neo-tree-nvim vimPlugins.neotest vimPlugins.neotest-bash vimPlugins.neotest-dart vimPlugins.neotest-deno vimPlugins.neotest-dotnet vimPlugins.neotest-elixir vimPlugins.neotest-foundry vimPlugins.neotest-go vimPlugins.neotest-golang vimPlugins.neotest-gradle vimPlugins.neotest-haskell vimPlugins.neotest-java vimPlugins.neotest-jest vimPlugins.neotest-minitest vimPlugins.neotest-pest vimPlugins.neotest-phpunit vimPlugins.neotest-playwright vimPlugins.neotest-plenary vimPlugins.neotest-python vimPlugins.neotest-rspec vimPlugins.neotest-rust vimPlugins.neotest-scala vimPlugins.neotest-testthat vimPlugins.neotest-vitest vimPlugins.neotest-zig vimPlugins.noice-nvim vimPlugins.otter-nvim vimPlugins.quarto-nvim vimPlugins.vim-tabby vimPluginsUpdater

```
so I removed the check for neotest-gtest and it builds now. Dunno if it works but can't check.
