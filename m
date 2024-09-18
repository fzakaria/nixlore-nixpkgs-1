From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.earthly-vim: init at 2024-04-02
Date: Wed, 18 Sep 2024 09:07:16 +0000
Message-ID: <340732.r2312082354@nixpkgs.nixlore.dev>
In-Reply-To: <340732@nixpkgs.nixlore.dev>
References: <340732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340732#pullrequestreview-2312082354
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you please add an entry to `generated.nix`? Just run `nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater -n'` and make sure to include only the changes related to this plugin. Thanks!
