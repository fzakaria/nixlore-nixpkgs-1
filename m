From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] fish: 3.6.1 -> 3.6.4
Date: Sat, 09 Dec 2023 11:28:57 +0000
Message-ID: <273036.r1773680780@nixpkgs.nixlore.dev>
In-Reply-To: <273036@nixpkgs.nixlore.dev>
References: <273036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273036#pullrequestreview-1773680780
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

Result of `nixpkgs-review pr 273036` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.writers

  24 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.prettybat
- direnv
- fish
- fish.doc
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.humantime-fish
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- oh-my-fish
- rtx
- swaynotificationcenter
- vimPlugins.cmp-fish
- vimPlugins.direnv-vim

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
