From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vimPlugins.rocks-nvim:_add_initLua_for_a_workin?= =?utf-8?q?g_out_of_the_box_exper=E2=80=A6?=
Date: Mon, 10 Feb 2025 12:25:11 +0000
Message-ID: <375083.c2647838593@nixpkgs.nixlore.dev>
In-Reply-To: <375083@nixpkgs.nixlore.dev>
References: <375083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375083#issuecomment-2647838593
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `$(nix-build -A neovim.tests.nvim_with_rocks_nvim)/bin/nvim +'Rocks install plenary.nvim'` should now work. I tested it without any `luarocks` in PATH and NVIM_APPNAME should hide the plugins from your main nvim, acting akin to a sandbox.
> 
> Ready for me

Is it possible to add such test to `passthru.tests` somewhere? Oh you are going to add it in the next PR? If so, never mind
