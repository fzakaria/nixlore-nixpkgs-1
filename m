From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: also run FFI tests
Date: Mon, 02 Jun 2025 12:56:29 +0000
Message-ID: <400669.c2930573276@nixpkgs.nixlore.dev>
In-Reply-To: <400669@nixpkgs.nixlore.dev>
References: <400669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400669#issuecomment-2930573276
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 400669`
Commit: `a5a1cfad6d36764edf9bd93797b02551df4b8adb`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- cbqn-replxx
- cbqn-standalone-replxx

  :white_check_mark: 6 packages built:

- cbqn
- cbqn-standalone
- cbqn-standalone.dev
- cbqn-standalone.lib
- cbqn.dev
- cbqn.lib

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- cbqn-replxx
- cbqn-standalone-replxx

  :white_check_mark: 6 packages built:

- cbqn
- cbqn-standalone
- cbqn-standalone.dev
- cbqn-standalone.lib
- cbqn.dev
- cbqn.lib

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- cbqn
- cbqn-replxx
- cbqn-standalone
- cbqn-standalone-replxx
- cbqn-standalone.dev
- cbqn-standalone.lib
- cbqn.dev
- cbqn.lib

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- cbqn
- cbqn-replxx
- cbqn-standalone
- cbqn-standalone-replxx
- cbqn-standalone.dev
- cbqn-standalone.lib
- cbqn.dev
- cbqn.lib

---

Error logs: `x86_64-linux`

cbqn-replxx
<pre>[1.9] search.c
[3.3] replxx_impl.cxx
[2.0] slash.c
[1.2] mut.c
[5.3] dyarith.singeli
[1.3] scan.c
[1.7] arithd.c
[0.1] link
76/76 in 7.3s
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash CC=cc -C test/ffi test
make: Entering directory '/build/source/test/ffi'
cc -O3 -g -c -fpic ffiTest.c -o ffiTest.o
cc -shared -olib.so ffiTest.o
Files test.expected and test.got are identical
mkdir -p sharedLibFolder && cp ../../libcbqn.so sharedLibFolder
cp: cannot stat '../../libcbqn.so': No such file or directory
make: *** [makefile:10: buildShared] Error 1
make: Leaving directory '/build/source/test/ffi'</pre>

cbqn-standalone-replxx
<pre>[1.5] mut.c
[1.7] search.c
[2.0] sort.c
[1.8] slash.c
[1.2] scan.c
[5.5] dyarith.singeli
[1.6] arithd.c
[0.1] link
76/76 in 7.4s
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash CC=cc -C test/ffi test
make: Entering directory '/build/source/test/ffi'
cc -O3 -g -c -fpic ffiTest.c -o ffiTest.o
cc -shared -olib.so ffiTest.o
Files test.expected and test.got are identical
mkdir -p sharedLibFolder && cp ../../libcbqn.so sharedLibFolder
cp: cannot stat '../../libcbqn.so': No such file or directory
make: *** [makefile:10: buildShared] Error 1
make: Leaving directory '/build/source/test/ffi'</pre>

---

Error logs: `aarch64-linux`

cbqn-replxx
<pre>[3.0] replxx_impl.cxx
[1.8] mut.c
[3.2] dyarith.singeli
[1.7] search.c
[2.2] slash.c
[1.9] scan.c
[2.4] arithd.c
[0.1] link
76/76 in 5.9s
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
check flags: SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash CC=cc -C test/ffi test
make: Entering directory '/build/source/test/ffi'
cc -O3 -g -c -fpic ffiTest.c -o ffiTest.o
cc -shared -olib.so ffiTest.o
Files test.expected and test.got are identical
mkdir -p sharedLibFolder && cp ../../libcbqn.so sharedLibFolder
cp: cannot stat '../../libcbqn.so': No such file or directory
make: *** [makefile:10: buildShared] Error 1
make: Leaving directory '/build/source/test/ffi'</pre>

cbqn-standalone-replxx
<pre>[3.1] replxx_impl.cxx
[1.9] mut.c
[3.4] dyarith.singeli
[1.9] search.c
[2.4] slash.c
[2.2] scan.c
[2.5] arithd.c
[0.1] link
76/76 in 6.3s
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
check flags: SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash CC=cc -C test/ffi test
make: Entering directory '/build/source/test/ffi'
cc -O3 -g -c -fpic ffiTest.c -o ffiTest.o
cc -shared -olib.so ffiTest.o
Files test.expected and test.got are identical
mkdir -p sharedLibFolder && cp ../../libcbqn.so sharedLibFolder
cp: cannot stat '../../libcbqn.so': No such file or directory
make: *** [makefile:10: buildShared] Error 1
make: Leaving directory '/build/source/test/ffi'</pre>

---

Error logs: `x86_64-darwin`

cbqn-standalone
<pre>      _timesTen in ffiTest.o
      _readTyped in ffiTest.o
  "_bqn_readI8Arr", referenced from:
      _readTyped in ffiTest.o
  "_bqn_readObjArr", referenced from:
      _readTyped in ffiTest.o
  "_bqn_shape", referenced from:
      _getShape in ffiTest.o
  "_bqn_toChar", referenced from:
      _readAtoms in ffiTest.o
  "_bqn_toF64", referenced from:
      _readAtoms in ffiTest.o
      _readTyped in ffiTest.o
      _add_args in ffiTest.o
  "_bqn_type", referenced from:
      _getType in ffiTest.o
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [makefile:25: buildLib] Error 1
make: Leaving directory '/private/tmp/nix-build-cbqn-standalone-0.9.0.drv-3/source/test/ffi'</pre>

cbqn-standalone-replxx
<pre>      _timesTen in ffiTest.o
      _readTyped in ffiTest.o
  "_bqn_readI8Arr", referenced from:
      _readTyped in ffiTest.o
  "_bqn_readObjArr", referenced from:
      _readTyped in ffiTest.o
  "_bqn_shape", referenced from:
      _getShape in ffiTest.o
  "_bqn_toChar", referenced from:
      _readAtoms in ffiTest.o
  "_bqn_toF64", referenced from:
      _readAtoms in ffiTest.o
      _readTyped in ffiTest.o
      _add_args in ffiTest.o
  "_bqn_type", referenced from:
      _getType in ffiTest.o
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [makefile:25: buildLib] Error 1
make: Leaving directory '/private/tmp/nix-build-cbqn-standalone-0.9.0.drv-1/source/test/ffi'</pre>

---

Error logs: `aarch64-darwin`

cbqn-standalone
<pre>      _timesTen in ffiTest.o
      _readTyped in ffiTest.o
  "_bqn_readI8Arr", referenced from:
      _readTyped in ffiTest.o
  "_bqn_readObjArr", referenced from:
      _readTyped in ffiTest.o
  "_bqn_shape", referenced from:
      _getShape in ffiTest.o
  "_bqn_toChar", referenced from:
      _readAtoms in ffiTest.o
  "_bqn_toF64", referenced from:
      _readAtoms in ffiTest.o
      _readTyped in ffiTest.o
      _add_args in ffiTest.o
  "_bqn_type", referenced from:
      _getType in ffiTest.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [makefile:25: buildLib] Error 1
make: Leaving directory '/private/tmp/nix-build-cbqn-standalone-0.9.0.drv-2/source/test/ffi'</pre>

cbqn-standalone-replxx
<pre>      _timesTen in ffiTest.o
      _readTyped in ffiTest.o
  "_bqn_readI8Arr", referenced from:
      _readTyped in ffiTest.o
  "_bqn_readObjArr", referenced from:
      _readTyped in ffiTest.o
  "_bqn_shape", referenced from:
      _getShape in ffiTest.o
  "_bqn_toChar", referenced from:
      _readAtoms in ffiTest.o
  "_bqn_toF64", referenced from:
      _readAtoms in ffiTest.o
      _readTyped in ffiTest.o
      _add_args in ffiTest.o
  "_bqn_type", referenced from:
      _getType in ffiTest.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [makefile:25: buildLib] Error 1
make: Leaving directory '/private/tmp/nix-build-cbqn-standalone-0.9.0.drv-0/source/test/ffi'</pre>
