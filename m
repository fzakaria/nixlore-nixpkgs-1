From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc-bootstrap: 1.28.1, 1.30.0 -> 1.41.0, ldc: 1.40.1 -> 1.41.0
Date: Sun, 15 Jun 2025 13:50:25 +0000
Message-ID: <414928.c2973880162@nixpkgs.nixlore.dev>
In-Reply-To: <414928@nixpkgs.nixlore.dev>
References: <414928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414928#issuecomment-2973880162
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414928`
Commit: `e994caeea68124a9d8513282ab436de81903d9b5`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- gtkd
- sambamba
- tilix

  :white_check_mark: 18 packages built:

- btdu
- cheesecutter
- dstep
- dtools
- dub
- inochi-creator
- inochi-session
- ldc
- ldc.include
- literate
- luneta
- onedrive
- onedrive.doc
- onedrive.man
- onedrivegui
- onedrivegui.dist
- rund
- serve-d

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- gtkd
- tilix

  :white_check_mark: 17 packages built:

- btdu
- dstep
- dtools
- dub
- inochi-creator
- inochi-session
- ldc
- ldc.include
- literate
- luneta
- onedrive
- onedrive.doc
- onedrive.man
- onedrivegui
- onedrivegui.dist
- rund
- serve-d

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- dtools
- gtkd
- sambamba
- serve-d

  :white_check_mark: 8 packages built:

- cheesecutter
- dstep
- dub
- ldc
- ldc.include
- literate
- luneta
- rund

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gtkd

  :white_check_mark: 9 packages built:

- dstep
- dtools
- dub
- ldc
- ldc.include
- literate
- luneta
- rund
- serve-d

---

Error logs: `x86_64-linux`

gtkd
<pre>ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ConfigurableT.d -ofgenerated/peas/peas/ConfigurableT.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/Engine.d -ofgenerated/peas/peas/Engine.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ExtensionBase.d -ofgenerated/peas/peas/ExtensionBase.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ExtensionSet.d -ofgenerated/peas/peas/ExtensionSet.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ObjectModule.d -ofgenerated/peas/peas/ObjectModule.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/PluginInfo.d -ofgenerated/peas/peas/PluginInfo.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/PluginManager.d -ofgenerated/peas/peas/PluginManager.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/PluginManagerView.d -ofgenerated/peas/peas/PluginManagerView.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peasc/peas.d -ofgenerated/peas/peasc/peas.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peasc/peastypes.d -ofgenerated/peas/peasc/peastypes.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/c/functions.d -ofgenerated/peas/peas/c/functions.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/c/types.d -ofgenerated/peas/peas/c/types.o
ar rcs libpeasd-3.a  generated/peas/peas/ActivatableIF.o generated/peas/peas/ActivatableT.o generated/peas/peas/ConfigurableIF.o generated/peas/peas/ConfigurableT.o generated/peas/peas/Engine.o generated/peas/peas/ExtensionBase.o generated/peas/peas/ExtensionSet.o generated/peas/peas/ObjectModule.o generated/peas/peas/PluginInfo.o generated/peas/peas/PluginManager.o generated/peas/peas/PluginManagerView.o generated/peas/peasc/peas.o generated/peas/peasc/peastypes.o generated/peas/peas/c/functions.o generated/peas/peas/c/types.o
ranlib libpeasd-3.a
ldc2 -O -Igenerated/gtkd -Idemos/gtkD/TestWindow -c demos/gtkD/TestWindow/TestTreeView.d -ofdemos/gtkD/TestWindow/TestTreeView.o
ldc2 -O -Igenerated/gtkd -Idemos/gtkD/TestWindow -c demos/gtkD/TestWindow/TestText.d -ofdemos/gtkD/TestWindow/TestText.o
demos/gtkD/TestWindow/TestText.d(43): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
make: *** [GNUmakefile:274: demos/gtkD/TestWindow/TestText.o] Error 1</pre>

sambamba
<pre>                   ^
BioD/contrib/undead/stream.d(1119): Deprecation: use of complex type `cfloat` is deprecated, use `std.complex.Complex!(float)` instead
  void write(cfloat x) { writeExact(&x, x.sizeof); }
                    ^
BioD/contrib/undead/stream.d(1120): Deprecation: use of complex type `cdouble` is deprecated, use `std.complex.Complex!(double)` instead
  void write(cdouble x) { writeExact(&x, x.sizeof); }
                     ^
BioD/contrib/undead/stream.d(1121): Deprecation: use of complex type `creal` is deprecated, use `std.complex.Complex!(real)` instead
  void write(creal x) { writeExact(&x, x.sizeof); }
                   ^
BioD/contrib/undead/doformat.d(494): Deprecation: use of complex type `creal` is deprecated, use `std.complex.Complex!(real)` instead
        creal vcreal;
              ^
BioD/contrib/undead/doformat.d(449): Deprecation: use of complex type `cfloat` is deprecated, use `std.complex.Complex!(float)` instead
        return *cast(T*)skipArg(typeid(T));
                                ^
BioD/bio/core/utils/stream.d(32): Error: switch case fallthrough - use 'goto case;' if intended
        case "w", "wb":
        ^
make: *** [Makefile:98: singleobj] Error 1</pre>

---

Error logs: `aarch64-linux`

gtkd
<pre>ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ConfigurableIF.d -ofgenerated/peas/peas/ConfigurableIF.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ConfigurableT.d -ofgenerated/peas/peas/ConfigurableT.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/Engine.d -ofgenerated/peas/peas/Engine.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ExtensionBase.d -ofgenerated/peas/peas/ExtensionBase.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ExtensionSet.d -ofgenerated/peas/peas/ExtensionSet.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ObjectModule.d -ofgenerated/peas/peas/ObjectModule.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/PluginInfo.d -ofgenerated/peas/peas/PluginInfo.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/PluginManager.d -ofgenerated/peas/peas/PluginManager.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/PluginManagerView.d -ofgenerated/peas/peas/PluginManagerView.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peasc/peas.d -ofgenerated/peas/peasc/peas.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peasc/peastypes.d -ofgenerated/peas/peasc/peastypes.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/c/functions.d -ofgenerated/peas/peas/c/functions.o
ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/c/types.d -ofgenerated/peas/peas/c/types.o
ar rcs libpeasd-3.a  generated/peas/peas/ActivatableIF.o generated/peas/peas/ActivatableT.o generated/peas/peas/ConfigurableIF.o generated/peas/peas/ConfigurableT.o generated/peas/peas/Engine.o generated/peas/peas/ExtensionBase.o generated/peas/peas/ExtensionSet.o generated/peas/peas/ObjectModule.o generated/peas/peas/PluginInfo.o generated/peas/peas/PluginManager.o generated/peas/peas/PluginManagerView.o generated/peas/peasc/peas.o generated/peas/peasc/peastypes.o generated/peas/peas/c/functions.o generated/peas/peas/c/types.o
ranlib libpeasd-3.a
ldc2 -O -Igenerated/gtkd -Idemos/gtkD/TestWindow -c demos/gtkD/TestWindow/TestScales.d -ofdemos/gtkD/TestWindow/TestScales.o
demos/gtkD/TestWindow/TestScales.d(56): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
make: *** [GNUmakefile:274: demos/gtkD/TestWindow/TestScales.o] Error 1</pre>

---

Error logs: `x86_64-darwin`

dtools
<pre>ld: warning: directory not found for option '-L/nix/store/mnaf8xi15bfkd28sm33sl44rjy464543-llvm-18.1.8-lib/lib/clang/18/lib/darwin'
ld: warning: directory not found for option '-L/nix/store/mnaf8xi15bfkd28sm33sl44rjy464543-llvm-18.1.8-lib/lib/clang/18/lib/darwin'
Running phase: checkPhase
check flags: -j5 SHELL=/nix/store/1ys14sy4jzaclkfrwvnqvid0d8p0lawh-bash-5.2p37/bin/bash CC=/nix/store/cm1kj0v0xpsql7fww3hv7f3z930k2fnw-clang-wrapper-19.1.7/bin/cc DMD=/nix/store/p4wkm70333sfg9hvkp1krdd99h5yh9bz-ldc-1.41.0/bin/ldmd2 INSTALL_DIR=\$\(out\) VERBOSE=y test_rdmd
/nix/store/p4wkm70333sfg9hvkp1krdd99h5yh9bz-ldc-1.41.0/bin/ldmd2 -m64 -fPIC -preview=dip1000 -w -de -ofgenerated/osx/64/rdmd_test rdmd_test.d
Warning: supplying the --target x86_64-apple-macos11.3 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
ld: warning: directory not found for option '-L/nix/store/mnaf8xi15bfkd28sm33sl44rjy464543-llvm-18.1.8-lib/lib/clang/18/lib/darwin'
generated/osx/64/rdmd_test generated/osx/64/rdmd -m64 \
   --rdmd-default-compiler=/nix/store/p4wkm70333sfg9hvkp1krdd99h5yh9bz-ldc-1.41.0/bin/ldmd2 \
   --test-compilers=/nix/store/p4wkm70333sfg9hvkp1krdd99h5yh9bz-ldc-1.41.0/bin/ldmd2 \

std.file.FileException@std/file.d(840): /private/tmp/force_src_.d: Permission denied
----------------
Did not succeed in using 'atos' for extra debug information.

??:? @trusted void std.file.writeImpl(scope const(char)[], scope const(char)*, scope const(void)[], bool) [0x1048a49dd]
??:? @safe void std.file.write!(immutable(char)[]).write(immutable(char)[], const(void[])) [0x104857040]
??:? void rdmd_test.runTests(immutable(char)[], immutable(char)[], immutable(char)[]) [0x1048510ca]
??:? _Dmain [0x10484fba7]
make: *** [Makefile:127: test_rdmd] Error 1</pre>

gtkd
<pre>ldc2 -O -Igenerated/gtkd -Idemos/gtkD/TestWindow -c demos/gtkD/TestWindow/TestWindow.d -ofdemos/gtkD/TestWindow/TestWindow.o
demos/gtkD/TestWindow/TestStock.d(46): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
demos/gtkD/TestWindow/TestScales.d(56): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
demos/gtkD/TestWindow/TestText.d(43): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
demos/gtkD/TestWindow/TestImage.d(54): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
demos/gtkD/TestWindow/TestThemes.d(42): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
demos/gtkD/TestWindow/TestIdle.d(59): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
make: *** [GNUmakefile:274: demos/gtkD/TestWindow/TestWindow.o] Error 1</pre>

sambamba
<pre>                   ^
BioD/contrib/undead/stream.d(1119): Deprecation: use of complex type `cfloat` is deprecated, use `std.complex.Complex!(float)` instead
  void write(cfloat x) { writeExact(&x, x.sizeof); }
                    ^
BioD/contrib/undead/stream.d(1120): Deprecation: use of complex type `cdouble` is deprecated, use `std.complex.Complex!(double)` instead
  void write(cdouble x) { writeExact(&x, x.sizeof); }
                     ^
BioD/contrib/undead/stream.d(1121): Deprecation: use of complex type `creal` is deprecated, use `std.complex.Complex!(real)` instead
  void write(creal x) { writeExact(&x, x.sizeof); }
                   ^
BioD/contrib/undead/doformat.d(494): Deprecation: use of complex type `creal` is deprecated, use `std.complex.Complex!(real)` instead
        creal vcreal;
              ^
BioD/contrib/undead/doformat.d(449): Deprecation: use of complex type `cfloat` is deprecated, use `std.complex.Complex!(float)` instead
        return *cast(T*)skipArg(typeid(T));
                                ^
BioD/bio/core/utils/stream.d(32): Error: switch case fallthrough - use 'goto case;' if intended
        case "w", "wb":
        ^
make: *** [Makefile:98: singleobj] Error 1</pre>

---

Error logs: `aarch64-darwin`

gtkd
<pre>ldc2 -O -Igenerated/gtkd -Idemos/gtkD/TestWindow -c demos/gtkD/TestWindow/TestWindow.d -ofdemos/gtkD/TestWindow/TestWindow.o
demos/gtkD/TestWindow/TestStock.d(46): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
demos/gtkD/TestWindow/TestScales.d(56): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
demos/gtkD/TestWindow/TestText.d(43): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
demos/gtkD/TestWindow/TestImage.d(54): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
demos/gtkD/TestWindow/TestThemes.d(42): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
demos/gtkD/TestWindow/TestIdle.d(59): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
make: *** [GNUmakefile:274: demos/gtkD/TestWindow/TestWindow.o] Error 1</pre>
