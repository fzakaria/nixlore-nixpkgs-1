From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim-unwrapped
Date: Sat, 25 May 2024 13:53:42 +0000
Message-ID: <314302.c2131276088@nixpkgs.nixlore.dev>
In-Reply-To: <314302@nixpkgs.nixlore.dev>
References: <314302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314302#issuecomment-2131276088
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[i had neovim flake locked to a specific commit](https://github.com/LamprosPitsillos/nixos-config/blob/147db4fbd2f33fea237cdfc726fa1fdad6f14973/flake.nix#L13)

I removed that and it now built fine , probably that was the issue , i forgot to unlock it some time ago
