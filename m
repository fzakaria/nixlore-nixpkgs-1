From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim
Date: Sat, 04 Nov 2023 23:23:18 +0000
Message-ID: <265510.c1793579359@nixpkgs.nixlore.dev>
In-Reply-To: <265510@nixpkgs.nixlore.dev>
References: <265510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265510#issuecomment-1793579359
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix build 'github:nixos/nixpkgs/nixos-unstable#neovim'` builds fine as well. Aren't you using some kind of overlay to get neovim nightly ? in which case this is not the appropriate repo

I used to ,but it's commended out now
https://github.com/LamprosPitsillos/nixos-config/blob/d45b623a4612765f7febf348e8fcab9f6ee8dfc5/home-manager/programs/nvim/nvim.nix#L13
