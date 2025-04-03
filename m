From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.packagesFromDirectoryRecursive: mark directories with `recurseIntoAttrs`
Date: Thu, 03 Apr 2025 14:05:35 +0000
Message-ID: <369421.c2775910786@nixpkgs.nixlore.dev>
In-Reply-To: <369421@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421#issuecomment-2775910786
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369421`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 5 packages failed to build:

- openbsd.cap_mkdb
- openbsd.mount
- openbsd.pfctl
- openbsd.su
- openbsd.sysctl

  :white_check_mark: 63 packages built:

- freebsd.boot-install
- freebsd.compat
- freebsd.freebsdSetupHook
- freebsd.libnetbsd
- freebsd.lorder
- freebsd.lorder.man
- freebsd.makeMinimal
- freebsd.ports
- freebsd.source
- freebsd.xargs-j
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
- openbsd.makedev
- openbsd.makefs
- openbsd.openbsdSetupHook
- openbsd.source
- tests.install-shell-files.install-bin
- tests.install-shell-files.install-bin-output
- tests.install-shell-files.install-bin-output.bin
- tests.install-shell-files.install-completion
- tests.install-shell-files.install-completion-cmd
- tests.install-shell-files.install-completion-fifo
- tests.install-shell-files.install-completion-inference
- tests.install-shell-files.install-completion-name
- tests.install-shell-files.install-completion-output
- tests.install-shell-files.install-completion-output.bin
- tests.install-shell-files.install-manpage
- tests.install-shell-files.install-manpage-outputs
- tests.install-shell-files.install-manpage-outputs.devman
- tests.install-shell-files.install-manpage-outputs.man
