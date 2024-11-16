From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.tree-sitter-orgmode: init at 1.3.2-1, luaPackages.orgmode: init at 0.3.61-1
Date: Sat, 16 Nov 2024 22:56:28 +0000
Message-ID: <356517.c2480839115@nixpkgs.nixlore.dev>
In-Reply-To: <356517@nixpkgs.nixlore.dev>
References: <356517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356517#issuecomment-2480839115
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's good to know. I agree it would make more sense to handle it that way. But, then it makes me wonder if we'd be better migrating this one to buildNeovimPlugin from the luarocks rockspec?

You are asking the wrong persons :p Marc and I are fans of https://github.com/nvim-neorocks/rocks.nvim . Speaking for myself, I like the rockspec approach for all the reasons mentioned at https://github.com/nvim-neorocks/. I think it's better for neovim in general, and for nixpkgs as well (explicit declaration of dependencies). I myself run a hybrid config with plugins installed from nixpkgs and via rocks.nvim. So if you fancy this approach, I am all for it !
