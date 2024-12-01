From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-dap-lldb: init at 2024-06-09
Date: Sun, 01 Dec 2024 01:24:10 +0000
Message-ID: <360625.c2509511508@nixpkgs.nixlore.dev>
In-Reply-To: <360625@nixpkgs.nixlore.dev>
References: <360625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360625#issuecomment-2509511508
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (it should depend on nvim-dap but they use a pcall so it actually doesn't throw an error, do we want to bundle it as a dep anyways?)

Yes, it still fails if it can't find `nvim-dap`

https://github.com/julianolf/nvim-dap-lldb/blob/81273514fdb5107b79090364b57a3ff5570bea21/lua/dap-lldb.lua#L22
https://github.com/julianolf/nvim-dap-lldb/blob/81273514fdb5107b79090364b57a3ff5570bea21/lua/dap-lldb.lua#L222
