From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.famous-quotes-nvim: init at 2025-05-07
Date: Wed, 07 May 2025 06:16:39 +0000
Message-ID: <404844.c2857199353@nixpkgs.nixlore.dev>
In-Reply-To: <404844@nixpkgs.nixlore.dev>
References: <404844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404844#issuecomment-2857199353
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hit a rate limit trying to run `nix-shell -p vimPluginsUpdater --run vim-plugins-updater`. @PerchunPak can you help me with that, please?

You should run
```
nix-shell -p vimPluginsUpdater --run vim-plugins-updater add mahyarmirrashed/famous-quotes.nvim
```
Otherwise the script will update the entire `vimPlugins` package set, which is not what you want.

Also, when you make a PR adding a new piece of software, please ensure to add some context in the PR description.
At minimum:
- Link to the upstream project
- A short description of what it is

Example: https://github.com/NixOS/nixpkgs/pull/402618
