From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.packagesFromDirectoryRecursive: mark directories with `recurseIntoAttrs`
Date: Thu, 03 Apr 2025 14:07:54 +0000
Message-ID: <369421.c2775918298@nixpkgs.nixlore.dev>
In-Reply-To: <369421@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421#issuecomment-2775918298
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369421`

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- freebsd.makeMinimal
- freebsd.ports
- netbsd.libterminfo
- openbsd.cap_mkdb
- openbsd.makedev
- openbsd.makefs
- openbsd.mount
- openbsd.pfctl
- openbsd.su
- openbsd.sysctl

  :white_check_mark: 52 packages built:

- freebsd.boot-install
- freebsd.freebsdSetupHook
- freebsd.lorder
- freebsd.lorder.man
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
- openbsd.lorder
- openbsd.make-rules
- openbsd.makeMinimal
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
