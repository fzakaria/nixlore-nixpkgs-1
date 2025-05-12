From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sta: unbreak on darwin
Date: Mon, 12 May 2025 01:29:03 +0000
Message-ID: <406304.r2831603911@nixpkgs.nixlore.dev>
In-Reply-To: <406304@nixpkgs.nixlore.dev>
References: <406304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406304#pullrequestreview-2831603911
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ nix build --print-build-logs --no-link --refresh github:NixOS/nixpkgs/pull/406304/head#sta
Found existing alias for "nix build". You should use: "nb"
sta-unstable> Running phase: unpackPhase
sta-unstable> unpacking source archive /nix/store/nlhlbwvmhkbp3sy3r3qallsl782gmnvw-source
sta-unstable> source root is source
sta-unstable> Running phase: patchPhase
sta-unstable> Running phase: autoreconfPhase
sta-unstable> autoreconf: export WARNINGS=
sta-unstable> autoreconf: Entering directory '.'
sta-unstable> autoreconf: configure.ac: not using Gettext
sta-unstable> autoreconf: running: aclocal --force
sta-unstable> autoreconf: configure.ac: tracing
sta-unstable> autoreconf: configure.ac: not using Libtool
sta-unstable> autoreconf: configure.ac: not using Intltool
sta-unstable> autoreconf: configure.ac: not using Gtkdoc
sta-unstable> autoreconf: running: /nix/store/al2a0kqslc7s5wqcq5rybv1qnbi0kxnj-autoconf-2.72/bin/autoconf --force
sta-unstable> autoreconf: configure.ac: not using Autoheader
sta-unstable> autoreconf: running: automake --add-missing --copy --force-missing
sta-unstable> configure.ac:3: installing './install-sh'
sta-unstable> configure.ac:3: installing './missing'
sta-unstable> Makefile.am: installing './depcomp'
sta-unstable> autoreconf: './install-sh' is updated
sta-unstable> autoreconf: Leaving directory '.'
sta-unstable> Running phase: updateAutotoolsGnuConfigScriptsPhase
sta-unstable> Running phase: configurePhase
sta-unstable> patching script interpreter paths in ./configure
sta-unstable> ./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/5mblgwjbmax2k1gksk5mpzak54m2k7z0-bash-5.2p37/bin/sh"
sta-unstable> configure flags: --disable-dependency-tracking --prefix=/nix/store/y0ald95kwqq122bbdcqhkb3g6s94dz5i-sta-unstable-2021-11-30
sta-unstable> checking for a BSD-compatible install... /nix/store/7snvxb9g7cb42vrma4almw8f5wh409rz-coreutils-9.7/bin/install -c
sta-unstable> checking whether build environment is sane... yes
sta-unstable> checking for a race-free mkdir -p... /nix/store/7snvxb9g7cb42vrma4almw8f5wh409rz-coreutils-9.7/bin/mkdir -p
sta-unstable> checking for gawk... gawk
sta-unstable> checking whether make sets $(MAKE)... yes
sta-unstable> checking whether make supports nested variables... yes
sta-unstable> checking whether the C++ compiler works... yes
sta-unstable> checking for C++ compiler default output file name... a.out
sta-unstable> checking for suffix of executables...
sta-unstable> checking whether we are cross compiling... no
sta-unstable> checking for suffix of object files... o
sta-unstable> checking whether the compiler supports GNU C++... yes
sta-unstable> checking whether clang++ accepts -g... yes
sta-unstable> checking for clang++ option to enable C++11 features... none needed
sta-unstable> checking whether make supports the include directive... yes (GNU style)
sta-unstable> checking dependency style of clang++... none
sta-unstable> checking that generated files are newer than configure... done
sta-unstable> configure: creating ./config.status
sta-unstable> config.status: creating Makefile
sta-unstable> config.status: executing depfiles commands
sta-unstable> Running phase: buildPhase
sta-unstable> build flags: SHELL=/nix/store/5mblgwjbmax2k1gksk5mpzak54m2k7z0-bash-5.2p37/bin/bash
sta-unstable> clang++ -DPACKAGE_NAME=\"Sta\" -DPACKAGE_TARNAME=\"sta\" -DPACKAGE_VERSION=\"0.1\" -DPACKAGE_STRING=\"Sta\ 0.1\" -DPACKAGE_BUGREPORT=\"simon.c.carter@gmail.com\" -DPACKAGE_URL=\"https://github.com/simonccarter/sta\" -I.     -g -O2 -c -o src/main.o src/main.cpp
sta-unstable> clang++ -DPACKAGE_NAME=\"Sta\" -DPACKAGE_TARNAME=\"sta\" -DPACKAGE_VERSION=\"0.1\" -DPACKAGE_STRING=\"Sta\ 0.1\" -DPACKAGE_BUGREPORT=\"simon.c.carter@gmail.com\" -DPACKAGE_URL=\"https://github.com/simonccarter/sta\" -I.     -g -O2 -c -o src/sta.o src/sta.cpp
sta-unstable> clang++  -g -O2   -o sta src/main.o src/sta.o
sta-unstable> Running phase: checkPhase
sta-unstable> /private/tmp/nix-build-sta-unstable-2021-11-30.drv-0/source/test /private/tmp/nix-build-sta-unstable-2021-11-30.drv-0/source
sta-unstable> Running cxxtest tests (40 tests)........................................OK!
sta-unstable> /private/tmp/nix-build-sta-unstable-2021-11-30.drv-0/source
sta-unstable> Running phase: installPhase
sta-unstable> install flags: SHELL=/nix/store/5mblgwjbmax2k1gksk5mpzak54m2k7z0-bash-5.2p37/bin/bash install
sta-unstable> make[1]: Entering directory '/private/tmp/nix-build-sta-unstable-2021-11-30.drv-0/source'
sta-unstable>  /nix/store/7snvxb9g7cb42vrma4almw8f5wh409rz-coreutils-9.7/bin/mkdir -p '/nix/store/y0ald95kwqq122bbdcqhkb3g6s94dz5i-sta-unstable-2021-11-30/bin'
sta-unstable>   /nix/store/7snvxb9g7cb42vrma4almw8f5wh409rz-coreutils-9.7/bin/install -c sta '/nix/store/y0ald95kwqq122bbdcqhkb3g6s94dz5i-sta-unstable-2021-11-30/bin'
sta-unstable> make[1]: Nothing to be done for 'install-data-am'.
sta-unstable> make[1]: Leaving directory '/private/tmp/nix-build-sta-unstable-2021-11-30.drv-0/source'
sta-unstable> Running phase: fixupPhase
sta-unstable> checking for references to /private/tmp/nix-build-sta-unstable-2021-11-30.drv-0/ in /nix/store/y0ald95kwqq122bbdcqhkb3g6s94dz5i-sta-unstable-2021-11-30...
sta-unstable> patching script interpreter paths in /nix/store/y0ald95kwqq122bbdcqhkb3g6s94dz5i-sta-unstable-2021-11-30
sta-unstable> stripping (with command strip and flags -S) in  /nix/store/y0ald95kwqq122bbdcqhkb3g6s94dz5i-sta-unstable-2021-11-30/bin
```

LGTM the checks build and pass

Reviewed-by: Enzime <Enzime@users.noreply.github.com>
