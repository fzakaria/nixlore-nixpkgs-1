From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.tree-sitter-orgmode: init at 1.3.2-1, luaPackages.orgmode: init at 0.3.61-1
Date: Sat, 16 Nov 2024 17:18:42 +0000
Message-ID: <356517.c2480672729@nixpkgs.nixlore.dev>
In-Reply-To: <356517@nixpkgs.nixlore.dev>
References: <356517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356517#issuecomment-2480672729
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > they now build the grammar in the plugin.
> 
> dont we need to still install the grammar though ? does the plugin need a C compiler to build the grammar (which is not good in nix) ?

https://github.com/nvim-orgmode/orgmode/releases/tag/0.3.1
>This is the last version that depends on https://github.com/nvim-treesitter/nvim-treesitter. New versions will install tree-sitter grammar automatically if it's missing.
If you are "migrating" from nvim-treesitter, follow instructions mentioned in https://github.com/nvim-orgmode/orgmode/issues/217#issuecomment-2026956347
