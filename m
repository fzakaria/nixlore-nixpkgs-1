From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc-bootstrap: 1.28.1, 1.30.0 -> 1.41.0, ldc: 1.40.1 -> 1.41.0
Date: Sun, 08 Jun 2025 13:34:39 +0000
Message-ID: <414928.c2954082712@nixpkgs.nixlore.dev>
In-Reply-To: <414928@nixpkgs.nixlore.dev>
References: <414928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414928#issuecomment-2954082712
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414928`

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/15518639402

---
### `x86_64-linux` (sandbox = true)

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

Error logs: `x86_64-linux`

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
### `aarch64-linux` (sandbox = true)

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

Error logs: `aarch64-linux`

gtkd
<pre>ldc2 -O -Igenerated/gtkd -Igenerated/peas -c generated/peas/peas/ExtensionBase.d -ofgenerated/peas/peas/ExtensionBase.o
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
ldc2 -O -Igenerated/gtkd -Idemos/gtkD/TestWindow -c demos/gtkD/TestWindow/TestDrawingArea.d -ofdemos/gtkD/TestWindow/TestDrawingArea.o
ldc2 -O -Igenerated/gtkd -Idemos/gtkD/TestWindow -c demos/gtkD/TestWindow/TestEntries.d -ofdemos/gtkD/TestWindow/TestEntries.o
ldc2 -O -Igenerated/gtkd -Idemos/gtkD/TestWindow -c demos/gtkD/TestWindow/TestTreeView.d -ofdemos/gtkD/TestWindow/TestTreeView.o
ldc2 -O -Igenerated/gtkd -Idemos/gtkD/TestWindow -c demos/gtkD/TestWindow/TestText.d -ofdemos/gtkD/TestWindow/TestText.o
demos/gtkD/TestWindow/TestText.d(43): Error: identifier expected inside `debug(...)`, not `1`
        debug(1)
              ^
make: *** [GNUmakefile:274: demos/gtkD/TestWindow/TestText.o] Error 1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- gtkd
- sambamba

  :white_check_mark: 10 packages built:

- cheesecutter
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

Error logs: `x86_64-darwin`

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
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- dtools
- gtkd
- serve-d

  :white_check_mark: 7 packages built:

- dstep
- dub
- ldc
- ldc.include
- literate
- luneta
- rund

---

Error logs: `aarch64-darwin`

dtools
<pre>Warning: supplying the --target arm64-apple-macos11.3 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
ld: warning: directory not found for option '-L/nix/store/v37lj7km7pad65gdw5fic4phlq8kc29q-llvm-18.1.8-lib/lib/clang/18/lib/darwin'
generated/osx/64/rdmd_test generated/osx/64/rdmd -m64 \
   --rdmd-default-compiler=/nix/store/iprfw7nvqjjd04la0qyzagjq5rfd8irw-ldc-1.41.0/bin/ldmd2 \
   --test-compilers=/nix/store/iprfw7nvqjjd04la0qyzagjq5rfd8irw-ldc-1.41.0/bin/ldmd2 \

object.Exception@rdmd_test.d(692): stat /private/tmp/ldmd2
mkdirRecurse /private/tmp/.rdmd-351
write /private/tmp/.rdmd-351/eval.DFE74C9E501C1EFFBAEFA9EA1F0F9C7F.d
dirEntries /private/tmp/.rdmd-351
stat /private/tmp/.rdmd-351/eval.DFE74C9E501C1EFFBAEFA9EA1F0F9C7F.d
mkdirRecurse /private/tmp/.rdmd-351
mkdirRecurse /private/tmp/.rdmd-351/rdmd-eval.DFE74C9E501C1EFFBAEFA9EA1F0F9C7F.d-823D24C9E87DEA1C03050606BA2739C6
lock /private/tmp/.rdmd-351/rdmd-eval.DFE74C9E501C1EFFBAEFA9EA1F0F9C7F.d-823D24C9E87DEA1C03050606BA2739C6/rdmd.lock
mkdirRecurse /private/tmp/.rdmd-351/rdmd-eval.DFE74C9E501C1EFFBAEFA9EA1F0F9C7F.d-823D24C9E87DEA1C03050606BA2739C6/objs
spawn ["/private/tmp/ldmd2", "-m64", "-d", "-v", "-o-", "/private/tmp/.rdmd-351/eval.DFE74C9E501C1EFFBAEFA9EA1F0F9C7F.d", "-I/private/tmp/.rdmd-351"]
remove /private/tmp/.rdmd-351/rdmd-eval.DFE74C9E501C1EFFBAEFA9EA1F0F9C7F.d-823D24C9E87DEA1C03050606BA2739C6/rdmd.deps
std.process.ProcessException@std/process.d(1302): Failed to execute '/private/tmp/ldmd2' (Permission denied)
----------------
----------------make: *** [Makefile:127: test_rdmd] Broken pipe: 13</pre>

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
