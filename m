From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: 5.6.1 -> 5.6.2
Date: Sat, 07 Jun 2025 20:39:56 +0000
Message-ID: <414838.c2952999224@nixpkgs.nixlore.dev>
In-Reply-To: <414838@nixpkgs.nixlore.dev>
References: <414838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414838#issuecomment-2952999224
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414838`
Commit: `8c4f36a2d8ee05b7c58fc63945d82fcf914bb0e4`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- cedille
- gcl

  :x: 81 packages failed to build:

- aerc
- afew
- afew.dist
- afew.doc
- afew.man
- agda
- alot
- alot.dist
- astroid
- auctex
- auctex.tex
- automysqlbackup
- cflow
- cscope
- easycrypt
- emacs
- emacs-gtk
- emacs-lsp-booster
- emacs-nox
- emacs-pgtk
- emacspeak
- framac
- idutils
- knot-dns
- knot-dns.bin
- knot-dns.dev
- knot-resolver
- knot-resolver.dev
- lbdb
- lieer
- lieer.dist
- mailutils
- mailutils.debug
- mozart2
- mozart2-binary
- mu
- mu.mu4e
- muchsync
- mujmap
- neomutt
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
- ocamlPackages.lambdapi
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
- vimPlugins.vim-agda
- vpp
- why3
- why3.dev
- xdp-tools
- xdp-tools.lib

  :white_check_mark: 5 packages built:

- asn
- firehol
- librenms
- mkpasswd
- whois

---

Error logs: `x86_64-linux`

mailutils
<pre>## -------------------------- ##

Please send 'mail/tests/testsuite.log' and all information you think might help:

   To: <bug-mailutils@gnu.org>
   Subject: [GNU Mailutils 3.18] testsuite: 1 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below 'mail/tests/testsuite.dir'.

make[4]: *** [Makefile:1491: check-local] Error 1
make[4]: Leaving directory '/build/mailutils-3.18/mail/tests'
make[3]: *** [Makefile:1356: check-am] Error 2
make[3]: Leaving directory '/build/mailutils-3.18/mail/tests'
make[2]: *** [Makefile:1569: check-recursive] Error 1
make[2]: Leaving directory '/build/mailutils-3.18/mail'
make[1]: *** [Makefile:1720: check] Error 2
make[1]: Leaving directory '/build/mailutils-3.18/mail'
make: *** [Makefile:1372: check-recursive] Error 1</pre>
