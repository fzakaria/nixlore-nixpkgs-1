From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.gitsigns-nvim: missing `plugin` directory
Date: Sun, 11 Jan 2026 07:02:54 +0000
Message-ID: <407318.c3734137395@nixpkgs.nixlore.dev>
In-Reply-To: <407318@nixpkgs.nixlore.dev>
References: <407318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407318#issuecomment-3734137395
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, in that case, the scm rockspec is out of date. That can happen, because non-lua directories have to be specified with the copy_directories field.

Well, we pull the rockspec from the github repo, so we are generating the `plugin` directory right now.

https://github.com/NixOS/nixpkgs/blob/4c41b0361812441bf3b4427195e57ab271d5167f/maintainers/scripts/luarocks-packages.csv#L28-L28
https://raw.githubusercontent.com/lewis6991/gitsigns.nvim/main/gitsigns.nvim-scm-1.rockspec

https://github.com/user-attachments/assets/dfc27164-4af3-454a-b5f8-9547d0314ce5

> Is there anything that speaks against using release tags of gitsigns.nvim? The plugin has automated release workflows. The author just doesn't merge them immediately, which isn't a bad thing as long as the releases don't get old enough to break.

I don't see why not, if they actually prepare releases. Now would be the best time to switch, since there wouldn't be a functional regression. Here's the history I see on luarocks for gitsigns
```
[scm-1](https://luarocks.org/modules/lewis6991/gitsigns.nvim/scm-1)dev1 year ago111 downloads
[2.0.0-1](https://luarocks.org/modules/lewis6991/gitsigns.nvim/2.0.0-1)1 day ago4 downloads
[1.0.2-1](https://luarocks.org/modules/lewis6991/gitsigns.nvim/1.0.2-1)300 days ago514 downloads
[1.0.1-1](https://luarocks.org/modules/lewis6991/gitsigns.nvim/1.0.1-1)326 days ago75 downloads
[1.0.0-1](https://luarocks.org/modules/lewis6991/gitsigns.nvim/1.0.0-1)337 days ago51 downloads
[0.9.0-1](https://luarocks.org/modules/lewis6991/gitsigns.nvim/0.9.0-1)1 year ago574 downloads
```
