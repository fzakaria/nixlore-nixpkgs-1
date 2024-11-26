From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.{spacevim,SpaceVim}: point to spacevim; spacevim: 1.8.0 -> 2.3.0
Date: Tue, 26 Nov 2024 20:45:50 +0000
Message-ID: <359304.c2501903118@nixpkgs.nixlore.dev>
In-Reply-To: <359304@nixpkgs.nixlore.dev>
References: <359304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359304#issuecomment-2501903118
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Kinda confused on the two aliases atm, sorry if it's just because I'm not very familiar with them. It seems like this was a top level package so it makes sense we'd have a top level alias. What happens with the vim alias?

There are three almost the same packages in nixpkgs

![image](https://github.com/user-attachments/assets/b313bb44-bdda-478d-a770-1e0a5ac64af3)


> The top-level package is [SpaceVim](https://github.com/SpaceVim/SpaceVim), a Vim/Neovim distribution (that is still maintained), not a plugin.

The top-level package hasn't been updated for almost four years (https://github.com/NixOS/nixpkgs/commit/1af5f62c1c00fee90fb461c991f1a1491e8aa19e), I would rather point users to auto-updatable version in vimPlugins. Also, we have multiple (Neo)Vim distributions in vimPlugins, so I don't see this as a problem. Note that top-level `spacevim` and `vimPlugins.SpaceVim` point to the same repository.
