From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cspell-nvim: init at 2024-11-21
Date: Fri, 10 Jan 2025 00:13:19 +0000
Message-ID: <372514.c2581486353@nixpkgs.nixlore.dev>
In-Reply-To: <372514@nixpkgs.nixlore.dev>
References: <372514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372514#issuecomment-2581486353
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with 
```
E5108: Error executing lua ...-2024-11-21/lua/cspell/code_actions/make_add_to_json.lua:1: module 'plenary.path' not found:
```
and
```
E5108: Error executing lua ...cspell.nvim-2024-11-21/lua/cspell/diagnostics/parser.lua:1: module 'null-ls.helpers' not found:
```
although I added both `plenary-nvim` and `none-ls-nvim` to `dependencies`.
