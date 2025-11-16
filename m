From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.gitsigns-nvim: missing `plugin` directory
Date: Sun, 16 Nov 2025 07:34:53 +0000
Message-ID: <407318.c3538249713@nixpkgs.nixlore.dev>
In-Reply-To: <407318@nixpkgs.nixlore.dev>
References: <407318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407318#issuecomment-3538249713
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/lewis6991/gitsigns.nvim/pull/1434
- https://github.com/lewis6991/gitsigns.nvim/issues/1433


> is is possible to force `vimPlugins` to accept a `buildVimPlugin` version of it? cuz `vimPluginsUpdater` complains if a plugin is already in `luaPackages`

Long term, it's better to wait for the release workflow to be fixed and to stick with SemVer releases.
In the meantime, we can override the rockspec.
