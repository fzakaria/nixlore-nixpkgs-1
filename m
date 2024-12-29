From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: guile-lzlib
Date: Sun, 29 Dec 2024 14:44:12 +0000
Message-ID: <369147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369147
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. build guile-lzlib on master

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6gdfq5gg9f8al4ihgnr0y73nam4rp8rl-0.3.0.tar.gz
source root is guile-lzlib
setting SOURCE_DATE_EPOCH to timestamp 1714337282 of file "guile-lzlib/tests/lzlib.scm"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force 
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/nsyr4v53v7pp36wy1zkbwf1s1m7ldnrh-autoconf-2.72/bin/autoconf --force
autoreconf: configure.ac: not using Autoheader
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:51: installing 'build-aux/compile'
configure.ac:8: installing 'build-aux/install-sh'
configure.ac:8: installing 'build-aux/missing'
Makefile.am: installing './INSTALL'
autoreconf: 'build-aux/install-sh' is updated
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/k1p802ljy52j0ps3p4ajdyqfkh64c1ni-bash-5.2p37/bin/sh"
configure flags: --disable-dependency-tracking --prefix=/nix/store/427gql9iv4rgb4lgc25ds9jzzfs0zkjp-guile-lzlib-0.3.0
checking for a BSD-compatible install... /nix/store/4yv8a6q845izy3pnrzbgy5rgrhzs861q-coreutils-9.5/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/4yv8a6q845izy3pnrzbgy5rgrhzs861q-coreutils-9.5/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking pkg-config is at least version 0.9.0... yes
configure: checking for guile 3.0
configure: found guile 3.0
checking for guile-3.0... no
checking for guile3.0... no
checking for guile-3... no
checking for guile3... no
checking for guile... /nix/store/n31icwdq4qx3kpvlswaf5hrq9rcg9dl1-guile-3.0.10/bin/guile
checking for Guile version >= 3.0... 3.0.10
checking for guild... /nix/store/n31icwdq4qx3kpvlswaf5hrq9rcg9dl1-guile-3.0.10/bin/guild
checking for guile-config... /nix/store/n31icwdq4qx3kpvlswaf5hrq9rcg9dl1-guile-3.0.10/bin/guile-config
checking for Guile site directory... /nix/store/n31icwdq4qx3kpvlswaf5hrq9rcg9dl1-guile-3.0.10/share/guile/site/3.0
checking for Guile site-ccache directory using pkgconfig... /nix/store/n31icwdq4qx3kpvlswaf5hrq9rcg9dl1-guile-3.0.10/lib/guile/3.0/site-ccache
checking for Guile extensions directory... /nix/store/n31icwdq4qx3kpvlswaf5hrq9rcg9dl1-guile-3.0.10/lib/guile/3.0/extensions
checking whether make supports the include directive... yes (GNU style)
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether gcc understands -c and -o together... yes
checking dependency style of gcc... none
checking lzlib's file name... 
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating lzlib/config.scm
config.status: creating pre-inst-env
config.status: executing depfiles commands
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/k1p802ljy52j0ps3p4ajdyqfkh64c1ni-bash-5.2p37/bin/bash GUILE_AUTO_COMPILE=0
  GEN      lzlib.go
wrote `lzlib.go'
  GEN      lzlib/config.go
wrote `lzlib/config.go'
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/k1p802ljy52j0ps3p4ajdyqfkh64c1ni-bash-5.2p37/bin/bash GUILE_AUTO_COMPILE=0 VERBOSE=y check
make  check-TESTS
make[1]: Entering directory '/build/guile-lzlib'
make[2]: Entering directory '/build/guile-lzlib'
FAIL: tests/lzlib.scm
=========================================
   guile-lzlib 0.3.0: ./test-suite.log
=========================================

# TOTAL: 12
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  12
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: tests/lzlib
=================

random seed for tests: 1735482797
test-name: null bytevector
location: /build/guile-lzlib/tests/lzlib.scm:86
source:
+ (test-assert
+  "null bytevector"
+  (compress-and-decompress
+   (make-bytevector (+ (random 100000) (* 20 1024)))))

;;; ("Uncompressed bytes:" 71101)
actual-value: #f
actual-error:
+ (wrong-type-arg #f "Wrong type to apply: ~S" (#f) (#f))
result: FAIL

test-name: random bytevector
location: /build/guile-lzlib/tests/lzlib.scm:90
source:
+ (test-assert
+  "random bytevector"
+  (compress-and-decompress
+   (random-bytevector (+ (random 100000) (* 20 1024)))))

;;; ("Uncompressed bytes:" 98099)
actual-value: #f
actual-error:
+ (wrong-type-arg #f "Wrong type to apply: ~S" (#f) (#f))
result: FAIL

test-name: small bytevector
location: /build/guile-lzlib/tests/lzlib.scm:93
source:
+ (test-assert
+  "small bytevector"
+  (compress-and-decompress (random-bytevector 127)))

;;; ("Uncompressed bytes:" 127)
actual-value: #f
actual-error:
+ (wrong-type-arg #f "Wrong type to apply: ~S" (#f) (#f))
result: FAIL

test-name: 1 bytevector
location: /build/guile-lzlib/tests/lzlib.scm:96
source:
+ (test-assert
+  "1 bytevector"
+  (compress-and-decompress (random-bytevector 1)))

;;; ("Uncompressed bytes:" 1)
actual-value: #f
actual-error:
+ (wrong-type-arg #f "Wrong type to apply: ~S" (#f) (#f))
result: FAIL

test-name: Bytevector of size relative to Lzip internal buffers (2 * dictionary)
location: /build/guile-lzlib/tests/lzlib.scm:99
source:
+ (test-assert
+  "Bytevector of size relative to Lzip internal buffers (2 * dictionary)"
+  (compress-and-decompress
+   (random-bytevector
+    (* 2 (dictionary-size+match-length-limit %default-compression-level)))))

;;; ("Uncompressed bytes:" 16777216)
actual-value: #f
actual-error:
+ (wrong-type-arg #f "Wrong type to apply: ~S" (#f) (#f))
result: FAIL

test-name: Bytevector of size relative to Lzip internal buffers (64KiB)
location: /build/guile-lzlib/tests/lzlib.scm:104
source:
+ (test-assert
+  "Bytevector of size relative to Lzip internal buffers (64KiB)"
+  (compress-and-decompress (random-bytevector (* 64 1024))))

;;; ("Uncompressed bytes:" 65536)
actual-value: #f
actual-error:
+ (wrong-type-arg #f "Wrong type to apply: ~S" (#f) (#f))
result: FAIL

test-name: Bytevector of size relative to Lzip internal buffers (64KiB-1)
location: /build/guile-lzlib/tests/lzlib.scm:107
source:
+ (test-assert
+  "Bytevector of size relative to Lzip internal buffers (64KiB-1)"
+  (compress-and-decompress (random-bytevector (#{1-}# (* 64 1024)))))

;;; ("Uncompressed bytes:" 65535)
actual-value: #f
actual-error:
+ (wrong-type-arg #f "Wrong type to apply: ~S" (#f) (#f))
result: FAIL

test-name: Bytevector of size relative to Lzip internal buffers (64KiB+1)
location: /build/guile-lzlib/tests/lzlib.scm:110
source:
+ (test-assert
+  "Bytevector of size relative to Lzip internal buffers (64KiB+1)"
+  (compress-and-decompress (random-bytevector (#{1+}# (* 64 1024)))))

;;; ("Uncompressed bytes:" 65537)
actual-value: #f
actual-error:
+ (wrong-type-arg #f "Wrong type to apply: ~S" (#f) (#f))
result: FAIL

test-name: Bytevector of size relative to Lzip internal buffers (1MiB)
location: /build/guile-lzlib/tests/lzlib.scm:113
source:
+ (test-assert
+  "Bytevector of size relative to Lzip internal buffers (1MiB)"
+  (compress-and-decompress (random-bytevector (* 1024 1024))))

;;; ("Uncompressed bytes:" 1048576)
actual-value: #f
actual-error:
+ (wrong-type-arg #f "Wrong type to apply: ~S" (#f) (#f))
result: FAIL

test-name: Bytevector of size relative to Lzip internal buffers (1MiB-1)
location: /build/guile-lzlib/tests/lzlib.scm:116
source:
+ (test-assert
+  "Bytevector of size relative to Lzip internal buffers (1MiB-1)"
+  (compress-and-decompress (random-bytevector (#{1-}# (* 1024 1024)))))

;;; ("Uncompressed bytes:" 1048575)
actual-value: #f
actual-error:
+ (wrong-type-arg #f "Wrong type to apply: ~S" (#f) (#f))
result: FAIL

test-name: Bytevector of size relative to Lzip internal buffers (1MiB+1)
location: /build/guile-lzlib/tests/lzlib.scm:119
source:
+ (test-assert
+  "Bytevector of size relative to Lzip internal buffers (1MiB+1)"
+  (compress-and-decompress (random-bytevector (#{1+}# (* 1024 1024)))))

;;; ("Uncompressed bytes:" 1048577)
actual-value: #f
actual-error:
+ (wrong-type-arg #f "Wrong type to apply: ~S" (#f) (#f))
result: FAIL

test-name: make-lzip-input-port/compressed
location: /build/guile-lzlib/tests/lzlib.scm:122
source:
+ (test-assert
+  "make-lzip-input-port/compressed"
+  (let* ((len (pk 'len (+ 10 (random 4000 %seed))))
+         (data (random-bytevector len))
+         (compressed
+          (make-lzip-input-port/compressed
+           (open-bytevector-input-port data)))
+         (result (call-with-lzip-input-port compressed get-bytevector-all)))
+    (pk (bytevector-length result) (bytevector-length data))
+    (bytevector=? result data)))

;;; (len 1887)
actual-value: #f
actual-error:
+ (wrong-type-arg #f "Wrong type to apply: ~S" (#f) (#f))
result: FAIL


============================================================================
Testsuite summary for guile-lzlib 0.3.0
============================================================================
# TOTAL: 12
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  12
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log
============================================================================
make[2]: *** [Makefile:724: test-suite.log] Error 1
make[2]: Leaving directory '/build/guile-lzlib'
make[1]: *** [Makefile:832: check-TESTS] Error 2
make[1]: Leaving directory '/build/guile-lzlib'
make: *** [Makefile:1036: check-am] Error 2

```
## Additional context

## Metadata

## Notify maintainers

@foo-dogsquared

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369147
