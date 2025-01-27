From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update on 2025-01-27
Date: Mon, 27 Jan 2025 20:07:35 +0000
Message-ID: <377390.c2616784132@nixpkgs.nixlore.dev>
In-Reply-To: <377390@nixpkgs.nixlore.dev>
References: <377390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377390#issuecomment-2616784132
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just gonna hold back `markview-nvim` until I can figure out what's going on with the rewrite and the treesitter errors.

EDIT: 

```bash
vimplugin-markview.nvim> Attempting to require module: markview.renderers.markdown
vimplugin-markview.nvim> Error detected while processing /nix/store/sldvmr2qpa37jynkqidmzb1sx3pybw6w-vimplugin-markview.nvim-2025-01-27/plugin/markview.lua:
vimplugin-markview.nvim> E5113: Error while calling lua chunk: ...d-0.10.3/share/nvim/runtime/lua/vim/treesitter/query.lua:694: Overriding existing directive conceal-patch!
vimplugin-markview.nvim> stack traceback:
vimplugin-markview.nvim>        [C]: in function 'error'
vimplugin-markview.nvim>        ...d-0.10.3/share/nvim/runtime/lua/vim/treesitter/query.lua:694: in function 'add_directive'
vimplugin-markview.nvim>        ...w-vimplugin-markview.nvim-2025-01-27/plugin/markview.lua:38: in main chunk
```
