From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.tssorter-nvim: init at 2024-08-16
Date: Fri, 13 Sep 2024 19:07:31 +0000
Message-ID: <338321.c2349959544@nixpkgs.nixlore.dev>
In-Reply-To: <338321@nixpkgs.nixlore.dev>
References: <338321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338321#issuecomment-2349959544
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, forgot about this. Though the commit message should be `vimPlugins.tssorter-nvim: init at 2024-08-16`. And this plugin depends on treesitter, specify it please like this https://github.com/NixOS/nixpkgs/blob/bd4f00ac7fa6b641777b5a7fb08911c456b4ed01/pkgs/applications/editors/vim/plugins/overrides.nix#L197-L199

Result of `nixpkgs-review pr 338321` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- vimPlugins.tssorter-nvim
- vimPluginsUpdater

Result of `nixpkgs-review pr 338321` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- vimPlugins.tssorter-nvim
- vimPluginsUpdater
