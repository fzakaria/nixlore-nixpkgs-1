From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fish: 3.6.4 -> 3.7.0
Date: Mon, 01 Jan 2024 18:40:52 +0000
Message-ID: <278105.c1873433947@nixpkgs.nixlore.dev>
In-Reply-To: <278105@nixpkgs.nixlore.dev>
References: <278105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278105#issuecomment-1873433947
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the failing darwin plugins are new, since I've experienced it before with fzf-fish.

Result of `nixpkgs-review pr 278105` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built:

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
- fishPlugins.pure
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- nix-direnv
- oh-my-fish
- rtx
- swaynotificationcenter
- vimPlugins.direnv-vim

---

Result of `nixpkgs-review pr 278105` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built:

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
- fishPlugins.pure
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- nix-direnv
- oh-my-fish
- rtx
- swaynotificationcenter
- vimPlugins.direnv-vim

---

Result of `nixpkgs-review pr 278105` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.pure

  21 packages built:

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
- fishPlugins.humantime-fish
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- nix-direnv
- oh-my-fish
- rtx
- vimPlugins.direnv-vim

---

Result of `nixpkgs-review pr 278105` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.pure

  21 packages built:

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
- fishPlugins.humantime-fish
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- nix-direnv
- oh-my-fish
- rtx
- vimPlugins.direnv-vim
