From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 13:17:35 +0000
Message-ID: <380691.c3160144008@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-3160144008
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me its a big one, https://github.com/NixOS/nixpkgs/commits/master/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix . Doesn't seem like they get updated any other time other than when I do these batch updates.

FWIW this is no longer a blocker since we don't have `nvim-treesitter` updating until we do the `master` -> `main` migration, anyways. The recent treesitter grammar updates are a manual process.
