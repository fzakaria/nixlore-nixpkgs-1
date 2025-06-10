From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic: if `$NIX_BUILD_SHELL` is not bash, setup failed by shopt
Date: Tue, 10 Jun 2025 19:16:37 +0000
Message-ID: <415487.c2960343540@nixpkgs.nixlore.dev>
In-Reply-To: <415487@nixpkgs.nixlore.dev>
References: <415487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415487#issuecomment-2960343540
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't really a bug, see https://discourse.nixos.org/t/nix-shell-does-not-use-my-users-shell-zsh/5588/6

I'd suggest using https://direnv.net instead or just running `zsh` manually in the shell. But don't set `NIX_BUILD_SHELL`.
