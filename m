From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Thu, 17 Oct 2024 10:07:38 +0000
Message-ID: <344541.c2419110494@nixpkgs.nixlore.dev>
In-Reply-To: <344541@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#issuecomment-2419110494
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for your efforts.

Speaking of eventual problems:
Some commit between b69de56fac8c2b6f8fd27f2eca01dcda8e0a4221..d4f247e89f6e10120f911e2e2d2254a050d0f732 caused `programs.neovim.plugins.<plugin>.config` ([example](https://github.com/obreitwi/dot_nixos/blob/main/modules/home/neovim/default.nix#L25)) to not show up in the final `vimrc` at all.

I have a suspicion that it might be this PR, wanted to leave a quick note prior to investigating further.
