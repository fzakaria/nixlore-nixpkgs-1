From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Mon, 30 Dec 2024 14:47:53 +0000
Message-ID: <359984.c2565575496@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#issuecomment-2565575496
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 359984`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- emacsPackages.manualPackages.structured-haskell-mode

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :x: 55 packages failed to build:

- freebsd.bin
- freebsd.bin.man
- freebsd.bsdlabel
- freebsd.cp
- freebsd.daemon
- freebsd.devfs
- freebsd.fdisk
- freebsd.geom
- freebsd.getent
- freebsd.iconv
- freebsd.id
- freebsd.ifconfig
- freebsd.lib80211
- freebsd.libbsdxml
- freebsd.libbsm
- freebsd.libcxxrt
- freebsd.libcxxrt.dev
- freebsd.libdwarf
- freebsd.libedit
- freebsd.libgeom
- freebsd.libifconfig
- freebsd.libipsec
- freebsd.libjail
- freebsd.libkiconv
- freebsd.libncurses
- freebsd.libncurses-tinfo
- freebsd.libpam
- freebsd.libradius
- freebsd.libstdthreads
- freebsd.libsysdecode
- freebsd.libufs
- freebsd.libxo
- freebsd.locale
- freebsd.make
- freebsd.mdconfig
- freebsd.newfs
- freebsd.newfs_msdos
- freebsd.newsyslog
- freebsd.ports
- freebsd.protect
- freebsd.pwd_mkdb
- freebsd.reboot
- freebsd.route
- freebsd.shutdown
- freebsd.stat
- freebsd.statHook
- freebsd.swapon
- freebsd.sysctl
- freebsd.truss
- freebsd.uudecode
- netbsd.libcurses
- netbsd.libedit
- netbsd.locale
- netbsd.make
- netbsd.man

  :white_check_mark: 98 packages built:

- emacsPackages.manualPackages.mu4e
- emacsPackages.manualPackages.notdeft
- emacsPackages.manualPackages.ott-mode
- emacsPackages.manualPackages.pod-mode
- emacsPackages.manualPackages.pod-mode.doc
- emacsPackages.manualPackages.prisma-mode
- emacsPackages.manualPackages.prolog-mode
- emacsPackages.manualPackages.rect-mark
- emacsPackages.manualPackages.sunrise-commander
- emacsPackages.manualPackages.sv-kalender
- emacsPackages.manualPackages.texpresso
- emacsPackages.manualPackages.tree-sitter-langs
- emacsPackages.manualPackages.tsc
- emacsPackages.manualPackages.urweb-mode
- emacsPackages.manualPackages.voicemacs
- emacsPackages.manualPackages.wat-mode
- emacsPackages.manualPackages.xapian-lite
- emacsPackages.manualPackages.yes-no
- emacsPackages.manualPackages.youtube-dl
- emacsPackages.manualPackages.zstd
- freebsd.bintrans
- freebsd.boot-install
- freebsd.cap_mkdb
- freebsd.compat
- freebsd.config
- freebsd.file2c
- freebsd.freebsdSetupHook
- freebsd.gencat
- freebsd.i18n
- freebsd.install
- freebsd.install.man
- freebsd.install.test
- freebsd.kldxref
- freebsd.libcapsicum
- freebsd.libcasper
- freebsd.libelf
- freebsd.libelf.man
- freebsd.libnetbsd
- freebsd.libnv
- freebsd.libsbuf
- freebsd.localedef
- freebsd.locales
- freebsd.lorder
- freebsd.lorder.man
- freebsd.makeMinimal
- freebsd.makefs
- freebsd.mkcsmapper
- freebsd.mkesdb
- freebsd.mkimg
- freebsd.mknod
- freebsd.mtree
- freebsd.rcorder
- freebsd.rpcgen
- freebsd.sed
- freebsd.services_mkdb
- freebsd.source
- freebsd.tsort
- freebsd.vtfontcvt
- freebsd.xargs-j
- freebsd.zfs-data
- netbsd.column
- netbsd.compat
- netbsd.compat.dev
- netbsd.config
- netbsd.dict
- netbsd.fts
- netbsd.genassym
- netbsd.gencat
- netbsd.getconf
- netbsd.getent
- netbsd.install
- netbsd.libterminfo
- netbsd.lorder
- netbsd.make-rules
- netbsd.makeMinimal
- netbsd.misc
- netbsd.mknod
- netbsd.mtree
- netbsd.nbperf
- netbsd.netbsdSetupHook
- netbsd.rpcgen
- netbsd.source
- netbsd.stat
- netbsd.statHook
- netbsd.tic
- netbsd.tsort
- netbsd.uudecode
- nixpkgs-manual
- openbsd.boot-config
- openbsd.boot-ctags
- openbsd.compat
- openbsd.compatHook
- openbsd.lorder
- openbsd.make-rules
- openbsd.makeMinimal
- openbsd.makefs
- openbsd.openbsdSetupHook
- openbsd.source
