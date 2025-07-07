From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfdt: Rename the package to pylibfdt
Date: Mon, 07 Jul 2025 16:41:12 +0000
Message-ID: <420985.c3045877833@nixpkgs.nixlore.dev>
In-Reply-To: <420985@nixpkgs.nixlore.dev>
References: <420985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420985#issuecomment-3045877833
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420985`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16116448367

---
### `x86_64-linux` (sandbox = true)

  :x: 1 package failed to build:

- python312Packages.libfdt

  :white_check_mark: 259 packages built:

- OVMFFull
- OVMFFull.fd
- alpine-make-vm-image
- argononed
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- binwalk
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- culvert
- debos
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- dt-schema
- dt-schema.dist
- dtc
- fwts
- ghidra-extensions.ghidraninja-ghidra-scripts
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- gnome-boxes
- goldboot
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- hot-resize
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- kata-runtime
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- lima
- lxd-lts
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- multipass
- nemu
- open-watcom-bin
- open-watcom-bin-unwrapped
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- out-of-tree
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
- python312Packages.openstacksdk
- python312Packages.openstacksdk.dist
- python312Packages.openstacksdk.man
- python312Packages.os-client-config
- python312Packages.os-client-config.dist
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.oslo-concurrency
- python312Packages.oslo-concurrency.dist
- python312Packages.oslo-db
- python312Packages.oslo-db.dist
- python312Packages.oslo-log
- python312Packages.oslo-log.dist
- python312Packages.oslo-metrics
- python312Packages.oslo-metrics.dist
- python312Packages.oslo-serialization
- python312Packages.oslo-serialization.dist
- python312Packages.oslo-utils
- python312Packages.oslo-utils.dist
- python312Packages.osprofiler
- python312Packages.osprofiler.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-barbicanclient
- python312Packages.python-barbicanclient.dist
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-glanceclient
- python312Packages.python-glanceclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-keystoneclient
- python312Packages.python-keystoneclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-novaclient
- python312Packages.python-novaclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-swiftclient
- python312Packages.python-swiftclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.libfdt
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.oslo-db
- python313Packages.oslo-db.dist
- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.oslo-serialization
- python313Packages.oslo-serialization.dist
- python313Packages.oslo-utils
- python313Packages.oslo-utils.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-cinderclient
- python313Packages.python-cinderclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-keystoneclient
- python313Packages.python-keystoneclient.dist
- python313Packages.python-neutronclient
- python313Packages.python-neutronclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist
- qemu
- qemu-utils
- qemu-utils.debug
- qemu-utils.doc
- qemu.debug
- qemu.doc
- qemu.ga
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_test
- qemu_test.debug
- qemu_test.doc
- qemu_test.ga
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- qtemu
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- restool
- snagboot
- snagboot.dist
- solo5
- solo5.debug
- spike
- sunxi-tools
- tests.devShellTools.nixos
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.references
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- ubootQemuX86
- ubootQemuX86_64
- ubootTools
- ubootTools.man
- vagrant
- virt-v2v
- vmctl
- zpool-auto-expand-partitions

---

Error logs: `x86_64-linux`

python312Packages.libfdt
<pre>dtc -I dts -O dtb -o test_props.dtb /build/source/tests/test_props.dts:	PASS
Traceback (most recent call last):
  File "/build/source/tests/pylibfdt_tests.py", line 13, in <module>
    import libfdt
  File "/build/source/pylibfdt/libfdt.py", line 12, in <module>
    import _libfdt
ModuleNotFoundError: No module named '_libfdt'
stderr:
/build/source/tests/run_tests.sh: line 1107: arithmetic syntax error

Summary of Failures:

9/9 pylibfdt   FAIL            0.21s   exit status 2

Ok:                8
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 11 packages failed to build:

- python312Packages.libfdt
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- ubootTuringRK1
- vagrant
- vmctl
- zepp-simulator
- zpool-auto-expand-partitions

  :white_check_mark: 263 packages built:

- OVMFFull
- OVMFFull.fd
- alpine-make-vm-image
- argononed
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- binwalk
- cloud-hypervisor
- cloud-hypervisor.debug
- cloud-init
- cloud-init.dist
- cloud-utils
- cloud-utils.guest
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- culvert
- debos
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- dt-schema
- dt-schema.dist
- dtc
- fwts
- ghidra-extensions.ghidraninja-ghidra-scripts
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- gnome-boxes
- goldboot
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- hot-resize
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- kata-runtime
- kvmtool
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- lima
- lxd-lts
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- nemu
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- out-of-tree
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
- python312Packages.openstacksdk
- python312Packages.openstacksdk.dist
- python312Packages.openstacksdk.man
- python312Packages.os-client-config
- python312Packages.os-client-config.dist
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.oslo-concurrency
- python312Packages.oslo-concurrency.dist
- python312Packages.oslo-db
- python312Packages.oslo-db.dist
- python312Packages.oslo-log
- python312Packages.oslo-log.dist
- python312Packages.oslo-metrics
- python312Packages.oslo-metrics.dist
- python312Packages.oslo-serialization
- python312Packages.oslo-serialization.dist
- python312Packages.oslo-utils
- python312Packages.oslo-utils.dist
- python312Packages.osprofiler
- python312Packages.osprofiler.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-barbicanclient
- python312Packages.python-barbicanclient.dist
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-glanceclient
- python312Packages.python-glanceclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-keystoneclient
- python312Packages.python-keystoneclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-novaclient
- python312Packages.python-novaclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-swiftclient
- python312Packages.python-swiftclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.libfdt
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.oslo-db
- python313Packages.oslo-db.dist
- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.oslo-serialization
- python313Packages.oslo-serialization.dist
- python313Packages.oslo-utils
- python313Packages.oslo-utils.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-cinderclient
- python313Packages.python-cinderclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-keystoneclient
- python313Packages.python-keystoneclient.dist
- python313Packages.python-neutronclient
- python313Packages.python-neutronclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist
- qemu
- qemu-utils
- qemu-utils.doc
- qemu.doc
- qemu.ga
- qemu_full
- qemu_full.doc
- qemu_full.ga
- qemu_kvm
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_test
- qemu_test.doc
- qemu_test.ga
- qtemu
- quickemu
- restool
- rkboot
- snagboot
- snagboot.dist
- spike
- sunxi-tools
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- ubootBananaPim64
- ubootCM3588NAS
- ubootNanoPCT4
- ubootNanoPCT6
- ubootOdroidC2
- ubootOlimexA64Olinuxino
- ubootOlimexA64Teres1
- ubootOrangePi3
- ubootOrangePi3B
- ubootOrangePi5
- ubootOrangePi5Plus
- ubootOrangePiZero2
- ubootOrangePiZero3
- ubootOrangePiZeroPlus2H5
- ubootPine64
- ubootPine64LTS
- ubootPinebook
- ubootPinebookPro
- ubootQemuAarch64
- ubootQuartz64B
- ubootROCPCRK3399
- ubootRaspberryPi3_64bit
- ubootRaspberryPi4_64bit
- ubootRock4CPlus
- ubootRock5ModelB
- ubootRock64
- ubootRock64v2
- ubootRockPi4
- ubootRockPiE
- ubootRockPro64
- ubootSopine
- ubootTools
- ubootTools.man

---

Error logs: `aarch64-linux`

python312Packages.libfdt
<pre>dtc -I dts -O dtb -o test_props.dtb /build/source/tests/test_props.dts:	PASS
Traceback (most recent call last):
  File "/build/source/tests/pylibfdt_tests.py", line 13, in <module>
    import libfdt
  File "/build/source/pylibfdt/libfdt.py", line 12, in <module>
    import _libfdt
ModuleNotFoundError: No module named '_libfdt'
stderr:
/build/source/tests/run_tests.sh: line 1107: arithmetic syntax error

Summary of Failures:

9/9 pylibfdt   FAIL            0.08s   exit status 2

Ok:                8
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

ubootTuringRK1
<pre>  CC      lib/sha1.o
  CC      lib/efi_loader/efi_string.o
  CC      lib/sha256.o
  CC      lib/gunzip.o
  CC      lib/efi_loader/efi_unicode_collation.o
  CC      lib/lz4_wrapper.o
  CC      lib/efi_loader/efi_var_common.o
  CC      lib/fdtdec.o
  CC      lib/qsort.o
  CC      lib/efi_loader/efi_var_mem.o
  CC      lib/hashtable.o
  CC      lib/errno.o
  CC      lib/efi_loader/efi_variable.o
  CC      lib/efi_loader/efi_var_file.o
  CC      lib/efi_loader/efi_watchdog.o
  CC      lib/display_options.o
  CC      lib/efi_loader/efi_disk.o
  CC      lib/efi_loader/efi_net.o
  CC      lib/crc32.o
  CC      lib/ctype.o</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 226 packages failed to build:

- OVMFFull
- OVMFFull.fd
- appvm
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- binwalk
- cloud-utils
- cloud-utils.guest
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- darwin.linux-builder (darwin.linux-builder-x86_64)
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- dtc
- fdroidserver
- fdroidserver.dist
- ghidra-extensions.ghidraninja-ghidra-scripts
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- goldboot
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- lima
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mgmt
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- out-of-tree
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- prometheus-libvirt-exporter
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
- python312Packages.libfdt
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.openstacksdk
- python312Packages.openstacksdk.dist
- python312Packages.openstacksdk.man
- python312Packages.os-client-config
- python312Packages.os-client-config.dist
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.oslo-concurrency
- python312Packages.oslo-concurrency.dist
- python312Packages.oslo-db
- python312Packages.oslo-db.dist
- python312Packages.oslo-log
- python312Packages.oslo-log.dist
- python312Packages.oslo-metrics
- python312Packages.oslo-metrics.dist
- python312Packages.oslo-serialization
- python312Packages.oslo-serialization.dist
- python312Packages.oslo-utils
- python312Packages.oslo-utils.dist
- python312Packages.osprofiler
- python312Packages.osprofiler.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-barbicanclient
- python312Packages.python-barbicanclient.dist
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-glanceclient
- python312Packages.python-glanceclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-keystoneclient
- python312Packages.python-keystoneclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-novaclient
- python312Packages.python-novaclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-swiftclient
- python312Packages.python-swiftclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.libfdt
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.oslo-db
- python313Packages.oslo-db.dist
- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.oslo-serialization
- python313Packages.oslo-serialization.dist
- python313Packages.oslo-utils
- python313Packages.oslo-utils.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-cinderclient
- python313Packages.python-cinderclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-keystoneclient
- python313Packages.python-keystoneclient.dist
- python313Packages.python-neutronclient
- python313Packages.python-neutronclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist
- qemu
- qemu-utils
- qemu-utils.doc
- qemu.doc
- qemu_full
- qemu_full.doc
- qemu_kvm
- qemu_kvm.doc
- qemu_test
- qemu_test.doc
- quickemu
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- virt-manager
- virt-viewer

---
### `aarch64-darwin` (sandbox = true)

  :x: 217 packages failed to build:

- appvm
- barbicanclient (python313Packages.python-barbicanclient)
- barbicanclient.dist (python313Packages.python-barbicanclient.dist)
- binwalk
- cloud-utils
- cloud-utils.guest
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- darwin.linux-builder
- darwin.linux-builder-x86_64
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- fdroidserver
- fdroidserver.dist
- ghidra-extensions.ghidraninja-ghidra-scripts
- glanceclient (python313Packages.python-glanceclient)
- glanceclient.dist (python313Packages.python-glanceclient.dist)
- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- ironicclient (python313Packages.python-ironicclient)
- ironicclient.dist (python313Packages.python-ironicclient.dist)
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- lima
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mgmt
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- out-of-tree
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.keystoneauth1
- python312Packages.keystoneauth1.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.openstacksdk
- python312Packages.openstacksdk.dist
- python312Packages.openstacksdk.man
- python312Packages.os-client-config
- python312Packages.os-client-config.dist
- python312Packages.osc-lib
- python312Packages.osc-lib.dist
- python312Packages.osc-placement
- python312Packages.osc-placement.dist
- python312Packages.oslo-concurrency
- python312Packages.oslo-concurrency.dist
- python312Packages.oslo-db
- python312Packages.oslo-db.dist
- python312Packages.oslo-log
- python312Packages.oslo-log.dist
- python312Packages.oslo-metrics
- python312Packages.oslo-metrics.dist
- python312Packages.oslo-serialization
- python312Packages.oslo-serialization.dist
- python312Packages.oslo-utils
- python312Packages.oslo-utils.dist
- python312Packages.osprofiler
- python312Packages.osprofiler.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-barbicanclient
- python312Packages.python-barbicanclient.dist
- python312Packages.python-cinderclient
- python312Packages.python-cinderclient.dist
- python312Packages.python-designateclient
- python312Packages.python-designateclient.dist
- python312Packages.python-glanceclient
- python312Packages.python-glanceclient.dist
- python312Packages.python-heatclient
- python312Packages.python-heatclient.dist
- python312Packages.python-ironicclient
- python312Packages.python-ironicclient.dist
- python312Packages.python-keystoneclient
- python312Packages.python-keystoneclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-manilaclient
- python312Packages.python-manilaclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-novaclient
- python312Packages.python-novaclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-openstackclient
- python312Packages.python-openstackclient.dist
- python312Packages.python-swiftclient
- python312Packages.python-swiftclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.python-watcherclient
- python312Packages.python-watcherclient.dist
- python312Packages.python-zaqarclient
- python312Packages.python-zaqarclient.dist
- python312Packages.python-zunclient
- python312Packages.python-zunclient.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python313Packages.keystoneauth1
- python313Packages.keystoneauth1.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python313Packages.openstacksdk
- python313Packages.openstacksdk.dist
- python313Packages.openstacksdk.man
- python313Packages.os-client-config
- python313Packages.os-client-config.dist
- python313Packages.osc-lib
- python313Packages.osc-lib.dist
- python313Packages.osc-placement
- python313Packages.osc-placement.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.oslo-db
- python313Packages.oslo-db.dist
- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.oslo-serialization
- python313Packages.oslo-serialization.dist
- python313Packages.oslo-utils
- python313Packages.oslo-utils.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-cinderclient
- python313Packages.python-cinderclient.dist
- python313Packages.python-designateclient
- python313Packages.python-designateclient.dist
- python313Packages.python-keystoneclient
- python313Packages.python-keystoneclient.dist
- python313Packages.python-neutronclient
- python313Packages.python-neutronclient.dist
- python313Packages.python-novaclient
- python313Packages.python-novaclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- swiftclient (python313Packages.python-swiftclient)
- swiftclient.dist (python313Packages.python-swiftclient.dist)
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- watcherclient (python313Packages.python-watcherclient)
- watcherclient.dist (python313Packages.python-watcherclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist
- qemu-utils
- qemu-utils.doc
- qemu_kvm
- qemu_kvm.doc
- qemu_test
- qemu_test.doc
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- virt-manager
- virt-viewer

  :white_check_mark: 7 packages built:

- dtc
- python312Packages.libfdt
- python313Packages.libfdt
- qemu
- qemu.doc
- qemu_full
- qemu_full.doc

---

Error logs: `aarch64-darwin`

binwalk
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sz17s3c58ci5r9p8js1q8rhyslc2l6ga-source
source root is source
Executing cargoSetupPostUnpackHook</pre>

diffoscopeMinimal
<pre>tests/comparators/test_docx.py::test_no_differences PASSED               [ 15%]
tests/comparators/test_docx.py::test_diff SKIPPED (requires docx2txt)    [ 15%]
tests/comparators/test_docx.py::test_compare_non_existing SKIPPED        [ 16%]
tests/comparators/test_dtb.py::test_identification PASSED                [ 16%]
tests/comparators/test_dtb.py::test_no_differences PASSED                [ 16%]
tests/comparators/test_dtb.py::test_diff PASSED                          [ 16%]
tests/comparators/test_dtb.py::test_compare_non_existing PASSED          [ 16%]
tests/comparators/test_elf.py::test_obj_identification PASSED            [ 16%]
tests/comparators/test_elf.py::test_obj_no_differences PASSED            [ 16%]
tests/comparators/test_elf.py::test_obj_compare_non_existing PASSED      [ 16%]
tests/comparators/test_elf.py::test_diff PASSED                          [ 17%]
tests/comparators/test_elf.py::test_lib_identification PASSED            [ 17%]
tests/comparators/test_elf.py::test_lib_no_differences PASSED            [ 17%]
tests/comparators/test_elf.py::test_lib_differences PASSED               [ 17%]
tests/comparators/test_elf.py::test_lib_compare_non_existing PASSED      [ 17%]
tests/comparators/test_elf.py::test_differences_with_dbgsym PASSED       [ 17%]
tests/comparators/test_elf.py::test_original_gnu_debuglink PASSED        [ 17%]
tests/comparators/test_elf.py::test_ignore_readelf_errors1_identify PASSED [ 18%]
tests/comparators/test_elf.py::test_ignore_readelf_errors2_identify PASSED [ 18%]
tests/comparators/test_elf.py::test_ignore_readelf_errors </pre>
