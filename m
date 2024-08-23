From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codecompanion.nvim: init at 2024-10-09
Date: Fri, 23 Aug 2024 08:44:28 +0000
Message-ID: <334011.r2256696911@nixpkgs.nixlore.dev>
In-Reply-To: <334011@nixpkgs.nixlore.dev>
References: <334011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334011#pullrequestreview-2256696911
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This plugin depends on curl, it is probably a good idea to patch it like here: https://github.com/NixOS/nixpkgs/blob/a4638fa3cbec7bdd5a79b212a75f1dc00957e011/pkgs/applications/editors/vim/plugins/overrides.nix#L316-L323

Also, this plugin relies on `plenary-nvim` and `nvim-treesitter`. Would it be possible to add them as dependencies, similar to [here](https://github.com/NixOS/nixpkgs/blob/bd4f00ac7fa6b641777b5a7fb08911c456b4ed01/pkgs/applications/editors/vim/plugins/overrides.nix#L197-L199)?
