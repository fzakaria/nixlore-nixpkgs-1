From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.gx-nvim: init at 2024-08-06
Date: Wed, 18 Sep 2024 09:11:12 +0000
Message-ID: <341240.r2312091290@nixpkgs.nixlore.dev>
In-Reply-To: <341240@nixpkgs.nixlore.dev>
References: <341240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341240#pullrequestreview-2312091290
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you please add an entry to `generated.nix`? Just run `nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater -n'` and make sure to include only the changes related to this plugin. Thanks!
