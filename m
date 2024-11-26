From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.{spacevim,SpaceVim}: point to spacevim; spacevim: 1.8.0 -> 2.3.0
Date: Tue, 26 Nov 2024 20:19:12 +0000
Message-ID: <359304.r2462593820@nixpkgs.nixlore.dev>
In-Reply-To: <359304@nixpkgs.nixlore.dev>
References: <359304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359304#pullrequestreview-2462593820
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

issue: These are two different things:

- The top-level package is [SpaceVim](https://github.com/SpaceVim/SpaceVim), a Vim/Neovim **distribution** (that is still maintained), **not a plugin**.
- `vimPlugins.spacevim` is an unmaintained (but not archived) plugin.

I would suggest to leave the top-level `SpaceVim` package as is and to deprecate or remove the unmaintained vim plugin.
