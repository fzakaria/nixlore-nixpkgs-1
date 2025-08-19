From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Tue, 19 Aug 2025 02:58:49 +0000
Message-ID: <371092.c3199043768@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#issuecomment-3199043768
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371092 --package pkgsCross.loongarch64-linux-mlibc.bash --package pkgsCross.x86_64-linux-mlibc.bash --package pkgsCross.aarch64-linux-mlibc.bash --package pkgsCross.riscv64-linux-mlibc.bash --package pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash --package pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash --package pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash --package pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash`
Commit: `89291175192defb1e6cf8b246573d71c23314a64`

---
### `aarch64-linux`

  :x: 24 packages failed to build:

- pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash
- pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.debug (pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.debug.debug, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.debug.dev, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.debug.doc, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.debug.info, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.debug.man)
- pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.dev (pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.dev.debug, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.dev.dev, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.dev.doc, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.dev.info, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.dev.man)
- pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.doc (pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.doc.debug, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.doc.dev, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.doc.doc, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.doc.info, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.doc.man)
- pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.info (pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.info.debug, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.info.dev, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.info.doc, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.info.info, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.info.man)
- pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.man (pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.man.debug, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.man.dev, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.man.doc, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.man.info, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.man.man)
- pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash
- pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.debug (pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.debug.debug, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.debug.dev, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.debug.doc, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.debug.info, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.debug.man)
- pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.dev (pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.dev.debug, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.dev.dev, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.dev.doc, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.dev.info, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.dev.man)
- pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.doc (pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.doc.debug, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.doc.dev, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.doc.doc, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.doc.info, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.doc.man)
- pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.info (pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.info.debug, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.info.dev, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.info.doc, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.info.info, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.info.man)
- pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.man (pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.man.debug, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.man.dev, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.man.doc, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.man.info, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.man.man)
- pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash
- pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.debug (pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.debug.debug, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.debug.dev, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.debug.doc, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.debug.info, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.debug.man)
- pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.dev (pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.dev.debug, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.dev.dev, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.dev.doc, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.dev.info, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.dev.man)
- pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.doc (pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.doc.debug, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.doc.dev, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.doc.doc, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.doc.info, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.doc.man)
- pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.info (pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.info.debug, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.info.dev, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.info.doc, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.info.info, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.info.man)
- pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.man (pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.man.debug, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.man.dev, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.man.doc, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.man.info, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.man.man)
- pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash
- pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.debug (pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.debug.debug, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.debug.dev, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.debug.doc, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.debug.info, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.debug.man)
- pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.dev (pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.dev.debug, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.dev.dev, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.dev.doc, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.dev.info, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.dev.man)
- pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.doc (pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.doc.debug, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.doc.dev, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.doc.doc, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.doc.info, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.doc.man)
- pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.info (pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.info.debug, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.info.dev, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.info.doc, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.info.info, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.info.man)
- pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.man (pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.man.debug, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.man.dev, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.man.doc, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.man.info, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.man.man)

  :white_check_mark: 24 packages built:

- pkgsCross.aarch64-linux-mlibc.bash
- pkgsCross.aarch64-linux-mlibc.bash.debug (pkgsCross.aarch64-linux-mlibc.bash.debug.debug, pkgsCross.aarch64-linux-mlibc.bash.debug.dev, pkgsCross.aarch64-linux-mlibc.bash.debug.doc, pkgsCross.aarch64-linux-mlibc.bash.debug.info, pkgsCross.aarch64-linux-mlibc.bash.debug.man)
- pkgsCross.aarch64-linux-mlibc.bash.dev (pkgsCross.aarch64-linux-mlibc.bash.dev.debug, pkgsCross.aarch64-linux-mlibc.bash.dev.dev, pkgsCross.aarch64-linux-mlibc.bash.dev.doc, pkgsCross.aarch64-linux-mlibc.bash.dev.info, pkgsCross.aarch64-linux-mlibc.bash.dev.man)
- pkgsCross.aarch64-linux-mlibc.bash.doc (pkgsCross.aarch64-linux-mlibc.bash.doc.debug, pkgsCross.aarch64-linux-mlibc.bash.doc.dev, pkgsCross.aarch64-linux-mlibc.bash.doc.doc, pkgsCross.aarch64-linux-mlibc.bash.doc.info, pkgsCross.aarch64-linux-mlibc.bash.doc.man)
- pkgsCross.aarch64-linux-mlibc.bash.info (pkgsCross.aarch64-linux-mlibc.bash.info.debug, pkgsCross.aarch64-linux-mlibc.bash.info.dev, pkgsCross.aarch64-linux-mlibc.bash.info.doc, pkgsCross.aarch64-linux-mlibc.bash.info.info, pkgsCross.aarch64-linux-mlibc.bash.info.man)
- pkgsCross.aarch64-linux-mlibc.bash.man (pkgsCross.aarch64-linux-mlibc.bash.man.debug, pkgsCross.aarch64-linux-mlibc.bash.man.dev, pkgsCross.aarch64-linux-mlibc.bash.man.doc, pkgsCross.aarch64-linux-mlibc.bash.man.info, pkgsCross.aarch64-linux-mlibc.bash.man.man)
- pkgsCross.loongarch64-linux-mlibc.bash
- pkgsCross.loongarch64-linux-mlibc.bash.debug (pkgsCross.loongarch64-linux-mlibc.bash.debug.debug, pkgsCross.loongarch64-linux-mlibc.bash.debug.dev, pkgsCross.loongarch64-linux-mlibc.bash.debug.doc, pkgsCross.loongarch64-linux-mlibc.bash.debug.info, pkgsCross.loongarch64-linux-mlibc.bash.debug.man)
- pkgsCross.loongarch64-linux-mlibc.bash.dev (pkgsCross.loongarch64-linux-mlibc.bash.dev.debug, pkgsCross.loongarch64-linux-mlibc.bash.dev.dev, pkgsCross.loongarch64-linux-mlibc.bash.dev.doc, pkgsCross.loongarch64-linux-mlibc.bash.dev.info, pkgsCross.loongarch64-linux-mlibc.bash.dev.man)
- pkgsCross.loongarch64-linux-mlibc.bash.doc (pkgsCross.loongarch64-linux-mlibc.bash.doc.debug, pkgsCross.loongarch64-linux-mlibc.bash.doc.dev, pkgsCross.loongarch64-linux-mlibc.bash.doc.doc, pkgsCross.loongarch64-linux-mlibc.bash.doc.info, pkgsCross.loongarch64-linux-mlibc.bash.doc.man)
- pkgsCross.loongarch64-linux-mlibc.bash.info (pkgsCross.loongarch64-linux-mlibc.bash.info.debug, pkgsCross.loongarch64-linux-mlibc.bash.info.dev, pkgsCross.loongarch64-linux-mlibc.bash.info.doc, pkgsCross.loongarch64-linux-mlibc.bash.info.info, pkgsCross.loongarch64-linux-mlibc.bash.info.man)
- pkgsCross.loongarch64-linux-mlibc.bash.man (pkgsCross.loongarch64-linux-mlibc.bash.man.debug, pkgsCross.loongarch64-linux-mlibc.bash.man.dev, pkgsCross.loongarch64-linux-mlibc.bash.man.doc, pkgsCross.loongarch64-linux-mlibc.bash.man.info, pkgsCross.loongarch64-linux-mlibc.bash.man.man)
- pkgsCross.riscv64-linux-mlibc.bash
- pkgsCross.riscv64-linux-mlibc.bash.debug (pkgsCross.riscv64-linux-mlibc.bash.debug.debug, pkgsCross.riscv64-linux-mlibc.bash.debug.dev, pkgsCross.riscv64-linux-mlibc.bash.debug.doc, pkgsCross.riscv64-linux-mlibc.bash.debug.info, pkgsCross.riscv64-linux-mlibc.bash.debug.man)
- pkgsCross.riscv64-linux-mlibc.bash.dev (pkgsCross.riscv64-linux-mlibc.bash.dev.debug, pkgsCross.riscv64-linux-mlibc.bash.dev.dev, pkgsCross.riscv64-linux-mlibc.bash.dev.doc, pkgsCross.riscv64-linux-mlibc.bash.dev.info, pkgsCross.riscv64-linux-mlibc.bash.dev.man)
- pkgsCross.riscv64-linux-mlibc.bash.doc (pkgsCross.riscv64-linux-mlibc.bash.doc.debug, pkgsCross.riscv64-linux-mlibc.bash.doc.dev, pkgsCross.riscv64-linux-mlibc.bash.doc.doc, pkgsCross.riscv64-linux-mlibc.bash.doc.info, pkgsCross.riscv64-linux-mlibc.bash.doc.man)
- pkgsCross.riscv64-linux-mlibc.bash.info (pkgsCross.riscv64-linux-mlibc.bash.info.debug, pkgsCross.riscv64-linux-mlibc.bash.info.dev, pkgsCross.riscv64-linux-mlibc.bash.info.doc, pkgsCross.riscv64-linux-mlibc.bash.info.info, pkgsCross.riscv64-linux-mlibc.bash.info.man)
- pkgsCross.riscv64-linux-mlibc.bash.man (pkgsCross.riscv64-linux-mlibc.bash.man.debug, pkgsCross.riscv64-linux-mlibc.bash.man.dev, pkgsCross.riscv64-linux-mlibc.bash.man.doc, pkgsCross.riscv64-linux-mlibc.bash.man.info, pkgsCross.riscv64-linux-mlibc.bash.man.man)
- pkgsCross.x86_64-linux-mlibc.bash
- pkgsCross.x86_64-linux-mlibc.bash.debug (pkgsCross.x86_64-linux-mlibc.bash.debug.debug, pkgsCross.x86_64-linux-mlibc.bash.debug.dev, pkgsCross.x86_64-linux-mlibc.bash.debug.doc, pkgsCross.x86_64-linux-mlibc.bash.debug.info, pkgsCross.x86_64-linux-mlibc.bash.debug.man)
- pkgsCross.x86_64-linux-mlibc.bash.dev (pkgsCross.x86_64-linux-mlibc.bash.dev.debug, pkgsCross.x86_64-linux-mlibc.bash.dev.dev, pkgsCross.x86_64-linux-mlibc.bash.dev.doc, pkgsCross.x86_64-linux-mlibc.bash.dev.info, pkgsCross.x86_64-linux-mlibc.bash.dev.man)
- pkgsCross.x86_64-linux-mlibc.bash.doc (pkgsCross.x86_64-linux-mlibc.bash.doc.debug, pkgsCross.x86_64-linux-mlibc.bash.doc.dev, pkgsCross.x86_64-linux-mlibc.bash.doc.doc, pkgsCross.x86_64-linux-mlibc.bash.doc.info, pkgsCross.x86_64-linux-mlibc.bash.doc.man)
- pkgsCross.x86_64-linux-mlibc.bash.info (pkgsCross.x86_64-linux-mlibc.bash.info.debug, pkgsCross.x86_64-linux-mlibc.bash.info.dev, pkgsCross.x86_64-linux-mlibc.bash.info.doc, pkgsCross.x86_64-linux-mlibc.bash.info.info, pkgsCross.x86_64-linux-mlibc.bash.info.man)
- pkgsCross.x86_64-linux-mlibc.bash.man (pkgsCross.x86_64-linux-mlibc.bash.man.debug, pkgsCross.x86_64-linux-mlibc.bash.man.dev, pkgsCross.x86_64-linux-mlibc.bash.man.doc, pkgsCross.x86_64-linux-mlibc.bash.man.info, pkgsCross.x86_64-linux-mlibc.bash.man.man)

---

Error logs: `aarch64-linux`

pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash
<pre>aarch64-unknown-linux-mlibc-gcc  -DPROGRAM=&#x27;&quot;bash&quot;&#x27; -DCONF_HOSTTYPE=&#x27;&quot;aarch64&quot;&#x27; -DCONF_OSTYPE=&#x27;&quot;linux-mlibc&quot;&#x27; -DCONF_MACHTYPE=&#x27;&quot;aarch64-unknown-linux-mlibc&quot;&#x27; -DCONF_VENDOR=&#x27;&quot;unknown&quot;&#x27; -DLOCALEDIR=&#x27;&quot;/nix/store/ky6h16x9995229svb667x9kavlsgas91-bash-interactive-static-aarch64-unknown-linux-mlibc-5.3p0/share/locale&quot;&#x27; -DPACKAGE=&#x27;&quot;bash&quot;&#x27; -DSHELL -DHAVE_CONFIG_H   -I.  -I. -I./include -I./lib -I./lib/intl -I/build/bash-5.3/lib/intl -Wno-parentheses -Wno-format-security   -g -O2 -c y.tab.c
rm -f ulimit.o
./mkbuiltins -D . ulimit.def
aarch64-unknown-linux-mlibc-gcc -c   -DHAVE_CONFIG_H -DSHELL -I. -I..  -I.. -I../include -I../lib -I. -I../lib/intl -I/build/bash-5.3/lib/intl -Wno-parentheses -Wno-format-security   -g -O2 ulimit.c || ( rm -f ulimit.c ; exit 1 )
rm -f ulimit.c
rm -f libbuiltins.a
aarch64-unknown-linux-mlibc-ar cr libbuiltins.a builtins.o alias.o bind.o break.o builtin.o caller.o cd.o colon.o command.o common.o declare.o echo.o enable.o eval.o evalfile.o evalstring.o exec.o exit.o fc.o fg_bg.o hash.o help.o history.o jobs.o kill.o let.o mapfile.o pushd.o read.o return.o set.o setattr.o shift.o source.o suspend.o test.o times.o trap.o type.o ulimit.o umask.o wait.o getopts.o shopt.o printf.o getopt.o bashgetopt.o complete.o
aarch64-unknown-linux-mlibc-ranlib libbuiltins.a
make[1]: Leaving directory &#x27;/build/bash-5.3/builtins&#x27;
make[1]: Entering directory &#x27;/build/bash-5.3/builtins&#x27;
make[1]: &#x27;pipesize.h&#x27; is up to date.
make[1]: Leaving directory &#x27;/build/bash-5.3/builtins&#x27;
rm -f redir.o
aarch64-unknown-linux-mlibc-gcc  -DPROGRAM=&#x27;&quot;bash&quot;&#x27; -DCONF_HOSTTYPE=&#x27;&quot;aarch64&quot;&#x27; -DCONF_OSTYPE=&#x27;&quot;linux-mlibc&quot;&#x27; -DCONF_MACHTYPE=&#x27;&quot;aarch64-unknown-linux-mlibc&quot;&#x27; -DCONF_VENDOR=&#x27;&quot;unknown&quot;&#x27; -DLOCALEDIR=&#x27;&quot;/nix/store/ky6h16x9995229svb667x9kavlsgas91-bash-interactive-static-aarch64-unknown-linux-mlibc-5.3p0/share/locale&quot;&#x27; -DPACKAGE=&#x27;&quot;bash&quot;&#x27; -DSHELL -DHAVE_CONFIG_H   -I.  -I. -I./include -I./lib -I./lib/intl -I/build/bash-5.3/lib/intl -Wno-parentheses -Wno-format-security   -g -O2 -c redir.c
rm -f bash
aarch64-unknown-linux-mlibc-gcc -L./builtins -L/nix/store/ky6h16x9995229svb667x9kavlsgas91-bash-interactive-static-aarch64-unknown-linux-mlibc-5.3p0/lib -L/nix/store/ky6h16x9995229svb667x9kavlsgas91-bash-interactive-static-aarch64-unknown-linux-mlibc-5.3p0/lib -L./lib/glob -L./lib/tilde  -L./lib/sh  -rdynamic -g -O2   -o bash shell.o eval.o y.tab.o general.o make_cmd.o print_cmd.o dispose_cmd.o execute_cmd.o variables.o copy_cmd.o error.o expr.o flags.o jobs.o subst.o hashcmd.o hashlib.o mailcheck.o trap.o input.o unwind_prot.o pathexp.o sig.o test.o version.o alias.o array.o arrayfunc.o assoc.o braces.o bracecomp.o bashhist.o bashline.o  list.o stringlib.o locale.o findcmd.o redir.o pcomplete.o pcomplib.o syntax.o xmalloc.o signames.o -lbuiltins -lglob -lsh -lreadline -lhistory -ltinfo -ltilde  lib/intl/libintl.a     -ldl
/nix/store/6hxfv7gzx4547qy82fj12dk6ffmplwzb-aarch64-unknown-linux-mlibc-binutils-2.44/bin/aarch64-unknown-linux-mlibc-ld: /nix/store/2vsh1wrh8rrpc992k88fnvlwij4442dd-mlibc-static-aarch64-unknown-linux-mlibc-6.1.1/lib/libc.a(options_ansi_generic_string.cpp.o): in function `strchrnul&#x27;:
(.text+0x960): multiple definition of `strchrnul&#x27;; ./lib/sh/libsh.a(strchrnul.o):/build/bash-5.3/lib/sh/strchrnul.c:26: first defined here
collect2: error: ld returned 1 exit status
make: *** [Makefile:635: bash] Error 1</pre>

pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash
<pre>loongarch64-unknown-linux-mlibc-gcc  -DPROGRAM=&#x27;&quot;bash&quot;&#x27; -DCONF_HOSTTYPE=&#x27;&quot;loongarch64&quot;&#x27; -DCONF_OSTYPE=&#x27;&quot;linux-mlibc&quot;&#x27; -DCONF_MACHTYPE=&#x27;&quot;loongarch64-unknown-linux-mlibc&quot;&#x27; -DCONF_VENDOR=&#x27;&quot;unknown&quot;&#x27; -DLOCALEDIR=&#x27;&quot;/nix/store/xf1k9l5fhyqhk803n2aw440mn3wqmp88-bash-interactive-static-loongarch64-unknown-linux-mlibc-5.3p0/share/locale&quot;&#x27; -DPACKAGE=&#x27;&quot;bash&quot;&#x27; -DSHELL -DHAVE_CONFIG_H   -I.  -I. -I./include -I./lib -I./lib/intl -I/build/bash-5.3/lib/intl -Wno-parentheses -Wno-format-security   -g -O2 -c y.tab.c
rm -f ulimit.o
./mkbuiltins -D . ulimit.def
loongarch64-unknown-linux-mlibc-gcc -c   -DHAVE_CONFIG_H -DSHELL -I. -I..  -I.. -I../include -I../lib -I. -I../lib/intl -I/build/bash-5.3/lib/intl -Wno-parentheses -Wno-format-security   -g -O2 ulimit.c || ( rm -f ulimit.c ; exit 1 )
rm -f ulimit.c
rm -f libbuiltins.a
loongarch64-unknown-linux-mlibc-ar cr libbuiltins.a builtins.o alias.o bind.o break.o builtin.o caller.o cd.o colon.o command.o common.o declare.o echo.o enable.o eval.o evalfile.o evalstring.o exec.o exit.o fc.o fg_bg.o hash.o help.o history.o jobs.o kill.o let.o mapfile.o pushd.o read.o return.o set.o setattr.o shift.o source.o suspend.o test.o times.o trap.o type.o ulimit.o umask.o wait.o getopts.o shopt.o printf.o getopt.o bashgetopt.o complete.o
loongarch64-unknown-linux-mlibc-ranlib libbuiltins.a
make[1]: Leaving directory &#x27;/build/bash-5.3/builtins&#x27;
make[1]: Entering directory &#x27;/build/bash-5.3/builtins&#x27;
make[1]: &#x27;pipesize.h&#x27; is up to date.
make[1]: Leaving directory &#x27;/build/bash-5.3/builtins&#x27;
rm -f redir.o
loongarch64-unknown-linux-mlibc-gcc  -DPROGRAM=&#x27;&quot;bash&quot;&#x27; -DCONF_HOSTTYPE=&#x27;&quot;loongarch64&quot;&#x27; -DCONF_OSTYPE=&#x27;&quot;linux-mlibc&quot;&#x27; -DCONF_MACHTYPE=&#x27;&quot;loongarch64-unknown-linux-mlibc&quot;&#x27; -DCONF_VENDOR=&#x27;&quot;unknown&quot;&#x27; -DLOCALEDIR=&#x27;&quot;/nix/store/xf1k9l5fhyqhk803n2aw440mn3wqmp88-bash-interactive-static-loongarch64-unknown-linux-mlibc-5.3p0/share/locale&quot;&#x27; -DPACKAGE=&#x27;&quot;bash&quot;&#x27; -DSHELL -DHAVE_CONFIG_H   -I.  -I. -I./include -I./lib -I./lib/intl -I/build/bash-5.3/lib/intl -Wno-parentheses -Wno-format-security   -g -O2 -c redir.c
rm -f bash
loongarch64-unknown-linux-mlibc-gcc -L./builtins -L/nix/store/xf1k9l5fhyqhk803n2aw440mn3wqmp88-bash-interactive-static-loongarch64-unknown-linux-mlibc-5.3p0/lib -L/nix/store/xf1k9l5fhyqhk803n2aw440mn3wqmp88-bash-interactive-static-loongarch64-unknown-linux-mlibc-5.3p0/lib -L./lib/glob -L./lib/tilde  -L./lib/sh  -rdynamic -g -O2   -o bash shell.o eval.o y.tab.o general.o make_cmd.o print_cmd.o dispose_cmd.o execute_cmd.o variables.o copy_cmd.o error.o expr.o flags.o jobs.o subst.o hashcmd.o hashlib.o mailcheck.o trap.o input.o unwind_prot.o pathexp.o sig.o test.o version.o alias.o array.o arrayfunc.o assoc.o braces.o bracecomp.o bashhist.o bashline.o  list.o stringlib.o locale.o findcmd.o redir.o pcomplete.o pcomplib.o syntax.o xmalloc.o signames.o -lbuiltins -lglob -lsh -lreadline -lhistory -ltinfo -ltilde  lib/intl/libintl.a     -ldl
/nix/store/7wrb3w9is14fwq7x5bvkqnbdy221w1ij-loongarch64-unknown-linux-mlibc-binutils-2.44/bin/loongarch64-unknown-linux-mlibc-ld: /nix/store/waxylgjw766fpwwk2wlnbigrxzzbxqfn-mlibc-static-loongarch64-unknown-linux-mlibc-6.1.1/lib/libc.a(options_ansi_generic_string.cpp.o): in function `strchrnul&#x27;:
(.text+0xdc0): multiple definition of `strchrnul&#x27;; ./lib/sh/libsh.a(strchrnul.o):/build/bash-5.3/lib/sh/strchrnul.c:26: first defined here
collect2: error: ld returned 1 exit status
make: *** [Makefile:635: bash] Error 1</pre>

pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash
<pre>riscv64-unknown-linux-mlibc-gcc  -DPROGRAM=&#x27;&quot;bash&quot;&#x27; -DCONF_HOSTTYPE=&#x27;&quot;riscv64&quot;&#x27; -DCONF_OSTYPE=&#x27;&quot;linux-mlibc&quot;&#x27; -DCONF_MACHTYPE=&#x27;&quot;riscv64-unknown-linux-mlibc&quot;&#x27; -DCONF_VENDOR=&#x27;&quot;unknown&quot;&#x27; -DLOCALEDIR=&#x27;&quot;/nix/store/jz5hzhf9gx44sjmwwsf0i93f1b41pgaw-bash-interactive-static-riscv64-unknown-linux-mlibc-5.3p0/share/locale&quot;&#x27; -DPACKAGE=&#x27;&quot;bash&quot;&#x27; -DSHELL -DHAVE_CONFIG_H   -I.  -I. -I./include -I./lib -I./lib/intl -I/build/bash-5.3/lib/intl -Wno-parentheses -Wno-format-security   -g -O2 -c y.tab.c
rm -f ulimit.o
./mkbuiltins -D . ulimit.def
riscv64-unknown-linux-mlibc-gcc -c   -DHAVE_CONFIG_H -DSHELL -I. -I..  -I.. -I../include -I../lib -I. -I../lib/intl -I/build/bash-5.3/lib/intl -Wno-parentheses -Wno-format-security   -g -O2 ulimit.c || ( rm -f ulimit.c ; exit 1 )
rm -f ulimit.c
rm -f libbuiltins.a
riscv64-unknown-linux-mlibc-ar cr libbuiltins.a builtins.o alias.o bind.o break.o builtin.o caller.o cd.o colon.o command.o common.o declare.o echo.o enable.o eval.o evalfile.o evalstring.o exec.o exit.o fc.o fg_bg.o hash.o help.o history.o jobs.o kill.o let.o mapfile.o pushd.o read.o return.o set.o setattr.o shift.o source.o suspend.o test.o times.o trap.o type.o ulimit.o umask.o wait.o getopts.o shopt.o printf.o getopt.o bashgetopt.o complete.o
riscv64-unknown-linux-mlibc-ranlib libbuiltins.a
make[1]: Leaving directory &#x27;/build/bash-5.3/builtins&#x27;
make[1]: Entering directory &#x27;/build/bash-5.3/builtins&#x27;
make[1]: &#x27;pipesize.h&#x27; is up to date.
make[1]: Leaving directory &#x27;/build/bash-5.3/builtins&#x27;
rm -f redir.o
riscv64-unknown-linux-mlibc-gcc  -DPROGRAM=&#x27;&quot;bash&quot;&#x27; -DCONF_HOSTTYPE=&#x27;&quot;riscv64&quot;&#x27; -DCONF_OSTYPE=&#x27;&quot;linux-mlibc&quot;&#x27; -DCONF_MACHTYPE=&#x27;&quot;riscv64-unknown-linux-mlibc&quot;&#x27; -DCONF_VENDOR=&#x27;&quot;unknown&quot;&#x27; -DLOCALEDIR=&#x27;&quot;/nix/store/jz5hzhf9gx44sjmwwsf0i93f1b41pgaw-bash-interactive-static-riscv64-unknown-linux-mlibc-5.3p0/share/locale&quot;&#x27; -DPACKAGE=&#x27;&quot;bash&quot;&#x27; -DSHELL -DHAVE_CONFIG_H   -I.  -I. -I./include -I./lib -I./lib/intl -I/build/bash-5.3/lib/intl -Wno-parentheses -Wno-format-security   -g -O2 -c redir.c
rm -f bash
riscv64-unknown-linux-mlibc-gcc -L./builtins -L/nix/store/jz5hzhf9gx44sjmwwsf0i93f1b41pgaw-bash-interactive-static-riscv64-unknown-linux-mlibc-5.3p0/lib -L/nix/store/jz5hzhf9gx44sjmwwsf0i93f1b41pgaw-bash-interactive-static-riscv64-unknown-linux-mlibc-5.3p0/lib -L./lib/glob -L./lib/tilde  -L./lib/sh  -rdynamic -g -O2   -o bash shell.o eval.o y.tab.o general.o make_cmd.o print_cmd.o dispose_cmd.o execute_cmd.o variables.o copy_cmd.o error.o expr.o flags.o jobs.o subst.o hashcmd.o hashlib.o mailcheck.o trap.o input.o unwind_prot.o pathexp.o sig.o test.o version.o alias.o array.o arrayfunc.o assoc.o braces.o bracecomp.o bashhist.o bashline.o  list.o stringlib.o locale.o findcmd.o redir.o pcomplete.o pcomplib.o syntax.o xmalloc.o signames.o -lbuiltins -lglob -lsh -lreadline -lhistory -ltinfo -ltilde  lib/intl/libintl.a     -ldl
/nix/store/g6jvg2wn7s4bm1i9kjd98765a42w4hc3-riscv64-unknown-linux-mlibc-binutils-2.44/bin/riscv64-unknown-linux-mlibc-ld: /nix/store/k4nsbycblvgp6sp4svy0fg8rfswvharq-mlibc-static-riscv64-unknown-linux-mlibc-6.1.1/lib/libc.a(options_ansi_generic_string.cpp.o): in function `strchrnul&#x27;:
(.text+0x73e): multiple definition of `strchrnul&#x27;; ./lib/sh/libsh.a(strchrnul.o):/build/bash-5.3/lib/sh/strchrnul.c:26: first defined here
collect2: error: ld returned 1 exit status
make: *** [Makefile:635: bash] Error 1</pre>

pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash
<pre>x86_64-unknown-linux-mlibc-gcc  -DPROGRAM=&#x27;&quot;bash&quot;&#x27; -DCONF_HOSTTYPE=&#x27;&quot;x86_64&quot;&#x27; -DCONF_OSTYPE=&#x27;&quot;linux-mlibc&quot;&#x27; -DCONF_MACHTYPE=&#x27;&quot;x86_64-unknown-linux-mlibc&quot;&#x27; -DCONF_VENDOR=&#x27;&quot;unknown&quot;&#x27; -DLOCALEDIR=&#x27;&quot;/nix/store/vi6r6hqxbsi3jr2p5hs9vh5vx83gidmc-bash-interactive-static-x86_64-unknown-linux-mlibc-5.3p0/share/locale&quot;&#x27; -DPACKAGE=&#x27;&quot;bash&quot;&#x27; -DSHELL -DHAVE_CONFIG_H   -I.  -I. -I./include -I./lib -I./lib/intl -I/build/bash-5.3/lib/intl -Wno-parentheses -Wno-format-security   -g -O2 -c y.tab.c
rm -f ulimit.o
./mkbuiltins -D . ulimit.def
x86_64-unknown-linux-mlibc-gcc -c   -DHAVE_CONFIG_H -DSHELL -I. -I..  -I.. -I../include -I../lib -I. -I../lib/intl -I/build/bash-5.3/lib/intl -Wno-parentheses -Wno-format-security   -g -O2 ulimit.c || ( rm -f ulimit.c ; exit 1 )
rm -f ulimit.c
rm -f libbuiltins.a
x86_64-unknown-linux-mlibc-ar cr libbuiltins.a builtins.o alias.o bind.o break.o builtin.o caller.o cd.o colon.o command.o common.o declare.o echo.o enable.o eval.o evalfile.o evalstring.o exec.o exit.o fc.o fg_bg.o hash.o help.o history.o jobs.o kill.o let.o mapfile.o pushd.o read.o return.o set.o setattr.o shift.o source.o suspend.o test.o times.o trap.o type.o ulimit.o umask.o wait.o getopts.o shopt.o printf.o getopt.o bashgetopt.o complete.o
x86_64-unknown-linux-mlibc-ranlib libbuiltins.a
make[1]: Leaving directory &#x27;/build/bash-5.3/builtins&#x27;
make[1]: Entering directory &#x27;/build/bash-5.3/builtins&#x27;
make[1]: &#x27;pipesize.h&#x27; is up to date.
make[1]: Leaving directory &#x27;/build/bash-5.3/builtins&#x27;
rm -f redir.o
x86_64-unknown-linux-mlibc-gcc  -DPROGRAM=&#x27;&quot;bash&quot;&#x27; -DCONF_HOSTTYPE=&#x27;&quot;x86_64&quot;&#x27; -DCONF_OSTYPE=&#x27;&quot;linux-mlibc&quot;&#x27; -DCONF_MACHTYPE=&#x27;&quot;x86_64-unknown-linux-mlibc&quot;&#x27; -DCONF_VENDOR=&#x27;&quot;unknown&quot;&#x27; -DLOCALEDIR=&#x27;&quot;/nix/store/vi6r6hqxbsi3jr2p5hs9vh5vx83gidmc-bash-interactive-static-x86_64-unknown-linux-mlibc-5.3p0/share/locale&quot;&#x27; -DPACKAGE=&#x27;&quot;bash&quot;&#x27; -DSHELL -DHAVE_CONFIG_H   -I.  -I. -I./include -I./lib -I./lib/intl -I/build/bash-5.3/lib/intl -Wno-parentheses -Wno-format-security   -g -O2 -c redir.c
rm -f bash
x86_64-unknown-linux-mlibc-gcc -L./builtins -L/nix/store/vi6r6hqxbsi3jr2p5hs9vh5vx83gidmc-bash-interactive-static-x86_64-unknown-linux-mlibc-5.3p0/lib -L/nix/store/vi6r6hqxbsi3jr2p5hs9vh5vx83gidmc-bash-interactive-static-x86_64-unknown-linux-mlibc-5.3p0/lib -L./lib/glob -L./lib/tilde  -L./lib/sh  -rdynamic -g -O2   -o bash shell.o eval.o y.tab.o general.o make_cmd.o print_cmd.o dispose_cmd.o execute_cmd.o variables.o copy_cmd.o error.o expr.o flags.o jobs.o subst.o hashcmd.o hashlib.o mailcheck.o trap.o input.o unwind_prot.o pathexp.o sig.o test.o version.o alias.o array.o arrayfunc.o assoc.o braces.o bracecomp.o bashhist.o bashline.o  list.o stringlib.o locale.o findcmd.o redir.o pcomplete.o pcomplib.o syntax.o xmalloc.o signames.o -lbuiltins -lglob -lsh -lreadline -lhistory -ltinfo -ltilde  lib/intl/libintl.a     -ldl
/nix/store/j82g2vq74ijk4ilfgvliax3s3iqwam39-x86_64-unknown-linux-mlibc-binutils-2.44/bin/x86_64-unknown-linux-mlibc-ld: /nix/store/i2j9hxki52c4h5pc6c3a44p0p6pbcy20-mlibc-static-x86_64-unknown-linux-mlibc-6.1.1/lib/libc.a(options_ansi_generic_string.cpp.o): in function `strchrnul&#x27;:
(.text+0x770): multiple definition of `strchrnul&#x27;; ./lib/sh/libsh.a(strchrnul.o):/build/bash-5.3/lib/sh/strchrnul.c:26: first defined here
collect2: error: ld returned 1 exit status
make: *** [Makefile:635: bash] Error 1</pre>
