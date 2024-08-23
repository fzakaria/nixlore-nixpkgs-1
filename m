From: "ptdewey" <ptdewey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.darkearth-nvim: init at 2024-07-19
Date: Fri, 23 Aug 2024 19:55:53 +0000
Message-ID: <336614.c2307726139@nixpkgs.nixlore.dev>
In-Reply-To: <336614@nixpkgs.nixlore.dev>
References: <336614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336614#issuecomment-2307726139
X-GitHub-Login: ptdewey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak I will get the `generated.nix` added. In terms of the other changes that were made in the commit, I didn't remove or update anything manually, but I believe the `nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "ptdewey/darkearth-nvim"'` command just sorted a couple of out-of-place plugins in the `vim-plugin-names` file. I can revert them to their previous places if necessary, but wouldn't it be better for them to be in the correct place to avoid dealing with this in the future? Thanks!
