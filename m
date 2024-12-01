From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.wezterm-nvim: init at 2024-09-26
Date: Sun, 01 Dec 2024 19:16:32 +0000
Message-ID: <360822.c2510214631@nixpkgs.nixlore.dev>
In-Reply-To: <360822@nixpkgs.nixlore.dev>
References: <360822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360822#issuecomment-2510214631
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This dependents on `wezterm` [here](https://github.com/willothy/wezterm.nvim/blob/032c33b621b96cc7228955b4352b48141c482098/lua/wezterm.lua#L35). We might start specifying `runtimeDeps`? (https://github.com/NixOS/nixpkgs/pull/358587)
