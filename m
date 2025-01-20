From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.tree-sitter-orgmode: init at 1.3.2-1, luaPackages.orgmode: init at 0.3.61-1
Date: Mon, 20 Jan 2025 21:10:28 +0000
Message-ID: <356517.c2603233331@nixpkgs.nixlore.dev>
In-Reply-To: <356517@nixpkgs.nixlore.dev>
References: <356517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356517#issuecomment-2603233331
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sry I missed your message.
> 
> I like the idea of neovim plugins requiring lua modules without those needing to follow a flat (neovim-compatible) install. Your PR could be a temporary fix though (with the drawback that it adds more packages to the nix cache).
> 
> > No C compiler found for installing tree-sitter grammar
> 
> I haven't looked yet but `:h treesitter` mentions `vim.treesitter.language.add('python', { path = "/path/to/python.so" })`, which we could add as a `passthru.initLua`. I might need to revisit dependency handling to account for new home-manager changes so what I suggest is that we merge the first 2 commits to avoid future git conflicts and since we will need those packages anyway and we'll revisit the final conversion to `buildNeovimPlugin` after.

Sounds good, I'll pull out the migration commit.
