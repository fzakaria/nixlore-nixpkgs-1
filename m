From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-emacs-bindings: init at 2016-10-07
Date: Thu, 22 Aug 2024 14:36:02 +0000
Message-ID: <267414.c2304836276@nixpkgs.nixlore.dev>
In-Reply-To: <267414@nixpkgs.nixlore.dev>
References: <267414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267414#issuecomment-2304836276
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @taranarmo,

Would you mind rebasing this PR when you have a moment? Also, could you please add an entry to `generated.nix`? Just run `nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater -n'
` and make sure to include only the changes related to this plugin. Thanks!

If it's not something you're concerned about anymore, feel free to close the PR—no worries at all. I totally understand if too much time has passed.
