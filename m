From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.jule-nvim: init at 2025-02-22
Date: Tue, 01 Apr 2025 20:46:45 +0000
Message-ID: <395235.r2734011200@nixpkgs.nixlore.dev>
In-Reply-To: <395235@nixpkgs.nixlore.dev>
References: <395235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395235#pullrequestreview-2734011200
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR doesn't actually add a plugin, please use a new updater from master

```
nix-build -A vimPluginsUpdater && ./result/bin/vim-plugins-updater add julelang/jule.nvim
```
