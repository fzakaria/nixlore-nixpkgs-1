From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix darwin build
Date: Tue, 19 Dec 2023 13:08:36 +0000
Message-ID: <275377.c1862729441@nixpkgs.nixlore.dev>
In-Reply-To: <275377@nixpkgs.nixlore.dev>
References: <275377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275377#issuecomment-1862729441
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 275377` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- deno
- python310Packages.nbdev
- python310Packages.nbdev.dist
- python311Packages.nbdev
- python311Packages.nbdev.dist
- quarto
- quartoMinimal
- vimPlugins.denops-vim
- vimPlugins.vim-pluto
