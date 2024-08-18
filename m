From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.helpview-nvim: init at 2024-08-12
Date: Sun, 18 Aug 2024 21:46:04 +0000
Message-ID: <334208.c2295406051@nixpkgs.nixlore.dev>
In-Reply-To: <334208@nixpkgs.nixlore.dev>
References: <334208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334208#issuecomment-2295406051
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's using nvim-treesitter here https://github.com/OXY2DEV/helpview.nvim/blob/c5e6446135a2ef9790f543d21a2b4aff68b6a020/ftplugin/help.lua#L4 but seems like it can fallback just fine. vimdoc is builtins in latest neovim https://github.com/neovim/neovim/blob/master/cmake.deps/deps.txt so it's not necessary.

Ok thanks !
Let's not have it then.
