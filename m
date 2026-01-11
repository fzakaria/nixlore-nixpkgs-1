From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.gitsigns-nvim: missing `plugin` directory
Date: Sun, 11 Jan 2026 06:58:27 +0000
Message-ID: <407318.c3734130043@nixpkgs.nixlore.dev>
In-Reply-To: <407318@nixpkgs.nixlore.dev>
References: <407318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407318#issuecomment-3734130043
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can see the `plugin` dir on `master` though so I think was handled previously. `gitsigns` is a `scm` based `luaPackage` not a release based one.

Ah, in that case, the scm rockspec is out of date. That can happen, because non-lua directories have to be specified with the `copy_directories` field. 
Is there anything that speaks against using release tags of gitsigns.nvim? The plugin has automated release workflows. The author just doesn't merge them immediately, which isn't a bad thing as long as the releases don't get old enough to break.
