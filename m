From: "yathxyz" <yathxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: neovim-fhs
Date: Sat, 21 Sep 2024 11:50:01 +0000
Message-ID: <281219.c2365158284@nixpkgs.nixlore.dev>
In-Reply-To: <281219@nixpkgs.nixlore.dev>
References: <281219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281219#issuecomment-2365158284
X-GitHub-Login: yathxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I want to use mason.nvim for lsp and dap servers that are unavailable on the NixOS repositories
> > 
> > 
> > I don't know if this will help you but I run mason.nvim as normal with https://github.com/nix-community/nix-ld
> 
> How do you make it work with `mason.vim`. Does your `mason.vim` install stuff from nixpkgs? Or you do something else? Can you please share some details (or your solution)?

I rely on https://github.com/nvim-lua/kickstart.nvim with very slight (insignificant) modifications.
It should just work out of the box for most cases.
