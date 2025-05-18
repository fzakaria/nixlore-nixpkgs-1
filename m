From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pluginupdate.py: GITHUB_API_TOKEN -> GITHUB_TOKEN; nvim-treesitter/update.py: source from nurr; vimPlugins.nvim-treesitter: update grammars
Date: Sun, 18 May 2025 06:05:18 +0000
Message-ID: <405955.c2888794761@nixpkgs.nixlore.dev>
In-Reply-To: <405955@nixpkgs.nixlore.dev>
References: <405955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405955#issuecomment-2888794761
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting these 3 updates because of failing tests.

```bash
 > Check failed!
       > Errors:
       > gdscript (highlights): ...d-0.11.1/share/nvim/runtime/lua/vim/treesitter/query.lua:373: Query error at 133:4. Invalid node type "underscore":
       >   (underscore)
       >    ^
       > julia (locals): ...d-0.11.1/share/nvim/runtime/lua/vim/treesitter/query.lua:373: Query error at 13:2. Invalid node type "let_binding":
       > (let_binding
       >  ^
       > tcl (indents): ...d-0.11.1/share/nvim/runtime/lua/vim/treesitter/query.lua:373: Query error at 5:4. Invalid node type "conditional":
       >   (conditional)
       >    ^
```
