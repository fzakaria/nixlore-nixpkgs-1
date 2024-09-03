From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: astronvim
Date: Tue, 03 Sep 2024 10:43:43 +0000
Message-ID: <311887.c2326201011@nixpkgs.nixlore.dev>
In-Reply-To: <311887@nixpkgs.nixlore.dev>
References: <311887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311887#issuecomment-2326201011
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Astronvim is stock neovim with config (from the repo readme): https://github.com/AstroNvim/AstroNvim

> AstroNvim is an aesthetically pleasing and feature-rich neovim config that is extensible and easy to use with a great set of plugins 

@Mic92 has some config using it at https://github.com/Mic92/dotfiles/blob/81d90cedbc772fbbf8c6f9b75b17585cdff4c58e/home/.config/nvim/init.lua#L40.

Explicitly configuring your own `nvim` `init.lua` is also [documented in their README](https://github.com/AstroNvim/AstroNvim?tab=readme-ov-file#minimal-confignviminitlua).

I'm not super sure if/what should be packaged with Nix in nixpkgs for this. Can you elaborate?
