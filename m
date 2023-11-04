From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim
Date: Sat, 04 Nov 2023 23:05:34 +0000
Message-ID: <265510.c1793576008@nixpkgs.nixlore.dev>
In-Reply-To: <265510@nixpkgs.nixlore.dev>
References: <265510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265510#issuecomment-1793576008
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure it's the channel you had problems with ? I just ran a `nix build .#neovim` on master with no issue

Strange ... i use unstable channel. Why is `nix-info -m` showing "nixos-23.05" ...
https://github.com/LamprosPitsillos/nixos-config/blob/d45b623a4612765f7febf348e8fcab9f6ee8dfc5/flake.nix#L4
