From: "Nine-H" <Nine-H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lunarvim:vim-illuminate internal error
Date: Wed, 04 Jun 2025 02:07:40 +0000
Message-ID: <394302.c2938074024@nixpkgs.nixlore.dev>
In-Reply-To: <394302@nixpkgs.nixlore.dev>
References: <394302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394302#issuecomment-2938074024
X-GitHub-Login: Nine-H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing this error and a related one when opening .cpp files. Lunarvim is only stable against neovim 0.9.5. There's an open ticket to update the neovim dependency, no timeline to fix. last update to main was rougly a year ago.

https://github.com/LunarVim/LunarVim/issues/4646

There was a neovim version bump in nix 25.05.

```
$ lvim --version
NVIM v0.11.2
Build type: Release
LuaJIT 2.1.1741730670
Run "nvim -V1 -v" for more info
```

Might be time to jump to a different vim distro.
