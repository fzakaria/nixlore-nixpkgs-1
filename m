From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.tree-sitter-orgmode: init at 1.3.2-1, luaPackages.orgmode: init at 0.3.61-1
Date: Sat, 16 Nov 2024 22:51:57 +0000
Message-ID: <356517.c2480837764@nixpkgs.nixlore.dev>
In-Reply-To: <356517@nixpkgs.nixlore.dev>
References: <356517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356517#issuecomment-2480837764
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nvim-orgmode actually maintain [a fork of tree-sitter-org](https://github.com/nvim-orgmode/tree-sitter-org), which they publish to luarocks as [tree-sitter-orgmode](https://luarocks.org/modules/kristijanhusak/tree-sitter-orgmode). They also publish their plugin as a luarocks package [with tree-sitter-orgmode as a dependency](https://github.com/nvim-orgmode/orgmode/blob/1d8c9b9417f8c8e9fb146d4f54fb1e90a4f7e534/.github/workflows/luarocks.yml#L42). neorg does the same (with tree-sitter-norg, although it's not listed in the rockspec dependencies yet). Perhaps it would be better to add the `tree-sitter-orgmode` and `orgmode` luarocks packages, and get those working with neovim?

That's good to know. I agree it would make more sense to handle it that way. But, then it makes me wonder if we'd be better migrating this one to buildNeovimPlugin from the luarocks rockspec?
