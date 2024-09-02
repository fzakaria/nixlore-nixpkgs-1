From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.tssorter-nvim: init at 2024-08-16
Date: Mon, 02 Sep 2024 18:23:32 +0000
Message-ID: <338321.r2276058073@nixpkgs.nixlore.dev>
In-Reply-To: <338321@nixpkgs.nixlore.dev>
References: <338321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338321#pullrequestreview-2276058073
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you please add an entry to `generated.nix`? Just run `nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater -n'` and make sure to include only the changes related to this plugin. Thanks!
