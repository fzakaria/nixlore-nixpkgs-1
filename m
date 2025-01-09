From: "muggenhor" <muggenhor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-stationeers-ic10: init at 2025-01-08
Date: Thu, 09 Jan 2025 12:48:05 +0000
Message-ID: <372338.c2580073725@nixpkgs.nixlore.dev>
In-Reply-To: <372338@nixpkgs.nixlore.dev>
References: <372338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372338#issuecomment-2580073725
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please run the updater again with some random plugin to fix the sorting

I had to use `nix run '.#vimPluginsUpdater' ...` instead of `nix-shell -p vimPluginsUpdate --run 'vim-plugins-updater ...'` as the documentation suggests (because the script is different on the `master` branch than my Nix install). I'll create a follow-up PR to update the docs.

The older version appeared to sort on (the final component from?) the URL instead of the plugin's package name.
