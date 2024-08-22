From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nap-nvim: init at 2023-11-13
Date: Thu, 22 Aug 2024 14:45:53 +0000
Message-ID: <286482.c2304858632@nixpkgs.nixlore.dev>
In-Reply-To: <286482@nixpkgs.nixlore.dev>
References: <286482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286482#issuecomment-2304858632
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please add an entry to `generated.nix`? Just run `nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater -n'
` and make sure to include only the changes related to this plugin. Thanks!
