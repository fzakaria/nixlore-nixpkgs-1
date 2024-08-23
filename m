From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.darkearth-nvim: init at 2024-07-19
Date: Fri, 23 Aug 2024 12:44:45 +0000
Message-ID: <336614.c2307019462@nixpkgs.nixlore.dev>
In-Reply-To: <336614@nixpkgs.nixlore.dev>
References: <336614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336614#issuecomment-2307019462
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please add an entry to `generated.nix`? Just run `nix-build -A vimPluginUpdater && vim-plugins-updater -n
` and make sure to include only the changes related to this plugin. Also please remove unrelated changes.

Thanks!
