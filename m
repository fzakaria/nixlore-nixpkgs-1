From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.{spacevim,SpaceVim}: point to spacevim; spacevim: 1.8.0 -> 2.3.0
Date: Tue, 26 Nov 2024 22:42:13 +0000
Message-ID: <359304.c2502086481@nixpkgs.nixlore.dev>
In-Reply-To: <359304@nixpkgs.nixlore.dev>
References: <359304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359304#issuecomment-2502086481
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [quick start guide](https://spacevim.org/quick-start-guide/) indicates that there is some build logic needed to get it working.

They just move the distribution in a folder where nvim can see it, and do some pretty logging. Nothing special in that script.

> Does `vimPlugins.SpaceVim` actually work?

Yeah, you are right. SpaceVim needs to be moved to ~/.config/nvim, or you have to edit init.toml in their repo somehow...

We probably should move distributions somewhere else from `vimPlugins`, but I don't care so much about these packages

CCing maintainer @fzakaria to hear their opinion
