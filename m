From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vimPlugins.rocks-nvim:_add_initLua_for_a_workin?= =?utf-8?q?g_out_of_the_box_exper=E2=80=A6?=
Date: Mon, 20 Jan 2025 22:01:05 +0000
Message-ID: <375083.c2603283610@nixpkgs.nixlore.dev>
In-Reply-To: <375083@nixpkgs.nixlore.dev>
References: <375083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375083#issuecomment-2603283610
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  nvimWithRocks = neovim.overrideAttrs({

    plugins = [ vimPlugins.rocks-nvim ];
  });
```
if I build ^ and start it with `NVIM_APPNAME=srkogneugneu result/bin/nvim` , `:Rocks install neotest` it all seems to work out of the box, which looks magical compared to what we have 1 year earlier. Seems like I just have to fix the styling and we are good to go.
