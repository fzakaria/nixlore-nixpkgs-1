From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim
Date: Sat, 04 Nov 2023 23:08:06 +0000
Message-ID: <265510.c1793576470@nixpkgs.nixlore.dev>
In-Reply-To: <265510@nixpkgs.nixlore.dev>
References: <265510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265510#issuecomment-1793576470
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Strange ... i use unstable channel. Why is `nix-info -m` showing "nixos-23.05" ... https://github.com/LamprosPitsillos/nixos-config/blob/d45b623a4612765f7febf348e8fcab9f6ee8dfc5/flake.nix#L4

no you use an unstable flake input.
your root users `nixos` channel is a bitrotten 23.05 channel
you probably want to pin your systems channels to your flake inputs: <https://ayats.org/blog/channels-to-flakes/>
