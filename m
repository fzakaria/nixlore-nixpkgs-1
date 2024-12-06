From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update instructions for individual vimPlugins are broken
Date: Fri, 06 Dec 2024 09:42:02 +0000
Message-ID: <362349.c2522660435@nixpkgs.nixlore.dev>
In-Reply-To: <362349@nixpkgs.nixlore.dev>
References: <362349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362349#issuecomment-2522660435
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, you have to use `vimPluginsUpdater` from master, the functionality is too new :)

```sh
nix-build -A vimPluginsUpdater && ./result/bin/vim-plugins-updater update "nvim-treesitter" "LazyVim"
```

BTW `LazyVim` and `lazy.nvim` are not the same
