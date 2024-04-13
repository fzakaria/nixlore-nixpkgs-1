From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.41.3 -> 1.42.3
Date: Sat, 13 Apr 2024 12:49:20 +0000
Message-ID: <303621.c2053637728@nixpkgs.nixlore.dev>
In-Reply-To: <303621@nixpkgs.nixlore.dev>
References: <303621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303621#issuecomment-2053637728
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 303621` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- windmill

  14 packages built:

- deno
- python311Packages.nbdev
- python311Packages.nbdev.dist
- python312Packages.nbdev
- python312Packages.nbdev.dist
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- silverbullet
- vimPlugins.denops-vim
- vimPlugins.vim-pluto

windmill fails on master due to pip-tools, lgtm.
