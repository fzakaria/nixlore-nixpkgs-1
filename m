From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim
Date: Sat, 04 Nov 2023 23:09:56 +0000
Message-ID: <265510.c1793576838@nixpkgs.nixlore.dev>
In-Reply-To: <265510@nixpkgs.nixlore.dev>
References: <265510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265510#issuecomment-1793576838
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build 'github:nixos/nixpkgs/nixos-unstable#neovim'` builds fine as well. Aren't you using some kind of overlay to get neovim nightly ? in which case this is not the appropriate repo
