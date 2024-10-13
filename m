From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux: versions later than 3.4 break default shell behaviour on darwin
Date: Sun, 13 Oct 2024 12:23:37 +0000
Message-ID: <348103.c2408959018@nixpkgs.nixlore.dev>
In-Reply-To: <348103@nixpkgs.nixlore.dev>
References: <348103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348103#issuecomment-2408959018
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, I don't have a way to replicate it ATM because all my machines are nixos or nix-darwin. There is a comment here that I think may be involved in the issue:

"Revert to using /bin/sh for #(), run-shell and if-shell - only popups change to use default-shell." (in https://github.com/tmux/tmux/issues/4162)

I will comment on this issue and see if anyone else notices this behavior.
