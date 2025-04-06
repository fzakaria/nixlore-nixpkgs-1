From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Sun, 06 Apr 2025 19:53:42 +0000
Message-ID: <396168.c2781613166@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#issuecomment-2781613166
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 396168`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- gcl

  :x: 1 package failed to build:

- mozart2

  :white_check_mark: 89 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.cubical
- agdaPackages.cubical-mini
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- alot
- alot.dist
- astroid
- auctex
- auctex.tex
- casync
- cflow
- cscope
- easycrypt
- emacs (emacs30)
- emacs-gtk (emacs30-gtk3)
- emacs-lsp-booster
- emacs-nox (emacs30-nox)
- emacs-pgtk (emacs30-pgtk)
- emacspeak
- framac
- haskellPackages.Agda
- haskellPackages.Agda.bin
- haskellPackages.Agda.data
- haskellPackages.Agda.doc
- haskellPackages.notmuch
- haskellPackages.notmuch.doc
- idutils
- knot-dns
- knot-dns.bin
- knot-dns.dev
- knot-resolver
- knot-resolver.dev
- lbdb
- lieer
- lieer.dist
- mu
- mu.mu4e
- muchsync
- mujmap
- neomutt
- nixpkgs-manual
- notifymuch
- notifymuch.dist
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notmuch.bindingconfig
- notmuch.emacs
- notmuch.info
- notmuch.man
- notmuch.vim (vimPlugins.notmuch-vim, vimPlugins.notmuch-vim.bindingconfig, vimPlugins.notmuch-vim.emacs, vimPlugins.notmuch-vim.info, vimPlugins.notmuch-vim.man, vimPlugins.notmuch-vim.vim)
- ovn
- prometheus-knot-exporter
- prometheus-knot-exporter.dist
- pycflow2dot (python312Packages.pycflow2dot)
- pycflow2dot.dist (python312Packages.pycflow2dot.dist)
- python312Packages.libknot
- python312Packages.libknot.dist
- python312Packages.notmuch
- python312Packages.notmuch.dist
- python312Packages.notmuch2
- python312Packages.notmuch2.dist
- python313Packages.libknot
- python313Packages.libknot.dist
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- python313Packages.pycflow2dot
- python313Packages.pycflow2dot.dist
- rtags
- supercollider_scel
- trexio
- trexio.dev
- tuntox
- why3
- why3.dev
- xdp-tools
- xdp-tools.lib

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- gcl

  :x: 1 package failed to build:

- mozart2

  :white_check_mark: 89 packages built:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.cubical
- agdaPackages.cubical-mini
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- alot
- alot.dist
- astroid
- auctex
- auctex.tex
- casync
- cflow
- cscope
- easycrypt
- emacs (emacs30)
- emacs-gtk (emacs30-gtk3)
- emacs-lsp-booster
- emacs-nox (emacs30-nox)
- emacs-pgtk (emacs30-pgtk)
- emacspeak
- framac
- haskellPackages.Agda
- haskellPackages.Agda.bin
- haskellPackages.Agda.data
- haskellPackages.Agda.doc
- haskellPackages.notmuch
- haskellPackages.notmuch.doc
- idutils
- knot-dns
- knot-dns.bin
- knot-dns.dev
- knot-resolver
- knot-resolver.dev
- lbdb
- lieer
- lieer.dist
- mu
- mu.mu4e
- muchsync
- mujmap
- neomutt
- nixpkgs-manual
- notifymuch
- notifymuch.dist
- notmuch
- notmuch-addrlookup
- notmuch-mailmover
- notmuch.bindingconfig
- notmuch.emacs
- notmuch.info
- notmuch.man
- notmuch.vim (vimPlugins.notmuch-vim, vimPlugins.notmuch-vim.bindingconfig, vimPlugins.notmuch-vim.emacs, vimPlugins.notmuch-vim.info, vimPlugins.notmuch-vim.man, vimPlugins.notmuch-vim.vim)
- ovn
- prometheus-knot-exporter
- prometheus-knot-exporter.dist
- pycflow2dot (python312Packages.pycflow2dot)
- pycflow2dot.dist (python312Packages.pycflow2dot.dist)
- python312Packages.libknot
- python312Packages.libknot.dist
- python312Packages.notmuch
- python312Packages.notmuch.dist
- python312Packages.notmuch2
- python312Packages.notmuch2.dist
- python313Packages.libknot
- python313Packages.libknot.dist
- python313Packages.notmuch
- python313Packages.notmuch.dist
- python313Packages.notmuch2
- python313Packages.notmuch2.dist
- python313Packages.pycflow2dot
- python313Packages.pycflow2dot.dist
- rtags
- supercollider_scel
- trexio
- trexio.dev
- tuntox
- why3
- why3.dev
- xdp-tools
- xdp-tools.lib
