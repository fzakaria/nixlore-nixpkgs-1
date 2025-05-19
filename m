From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.gitsigns-nvim: missing `plugin` directory
Date: Mon, 19 May 2025 13:30:28 +0000
Message-ID: <407318.c2891046736@nixpkgs.nixlore.dev>
In-Reply-To: <407318@nixpkgs.nixlore.dev>
References: <407318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407318#issuecomment-2891046736
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which begs the question, is this only a problem with `gitsigns.nvim` or do other rockspecs have the same discrepancy? Or is that for upstream plugin authors to figure out?

This is an issue because gitsigns.nvim uses an outdated version of the luarocks-tag-release GitHub action. The latest version auto-detects Neovim runtime directories. 
As long as plugins use the latest version, of the GitHub action, they should be fine.
