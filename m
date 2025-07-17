From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.99.4 -> 4.99.5
Date: Thu, 17 Jul 2025 12:48:27 +0000
Message-ID: <421465.c3083947063@nixpkgs.nixlore.dev>
In-Reply-To: <421465@nixpkgs.nixlore.dev>
References: <421465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421465#issuecomment-3083947063
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421465 --skip-package herwig --skip-package thepeg --skip-package-regex .*rivet.*`
Commit: `e862646fc1bb6d88a750f3692ce5428104b80fb1`

---
### `x86_64-linux`

  :fast_forward: 11 packages marked as broken and skipped:

- lixPackageSets.lix_2_90.colmena
- lixPackageSets.lix_2_90.lix
- lixPackageSets.lix_2_90.lix.debug
- lixPackageSets.lix_2_90.lix.dev
- lixPackageSets.lix_2_90.lix.devdoc
- lixPackageSets.lix_2_90.lix.doc
- lixPackageSets.lix_2_90.lix.man
- lixPackageSets.lix_2_90.nix-direnv
- lixPackageSets.lix_2_90.nix-eval-jobs
- lixPackageSets.lix_2_90.nix-fast-build
- lixPackageSets.lix_2_90.nix-fast-build.dist

  :x: 20 packages failed to build:

- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- datalad.dist (python313Packages.datalad.dist)
- explain
- explain.bin
- explain.dev
- explain.doc
- explain.man
- lixStatic
- lixStatic.dev
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- x2goserver

  :white_check_mark: 149 packages built:

- argus
- dyndnsc
- dyndnsc.dist
- ecryptfs
- enpass
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- git-annex-metadata-gui.dist
- git-annex.doc (haskellPackages.git-annex.doc)
- handheld-daemon
- handheld-daemon.dist
- hepmc3
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.koi
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- ledfx
- ledfx.dist
- lix (lixPackageSets.lix_2_91.lix, lixPackageSets.stable.lix)
- lix.debug (lixPackageSets.lix_2_91.lix.debug, lixPackageSets.stable.lix.debug)
- lix.dev (lixPackageSets.lix_2_91.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.lix_2_91.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.lix_2_91.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.lix_2_91.lix.man, lixPackageSets.stable.lix.man)
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_93.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_93.lix)
- lixPackageSets.latest.lix.debug (lixPackageSets.lix_2_93.lix.debug)
- lixPackageSets.latest.lix.dev (lixPackageSets.lix_2_93.lix.dev)
- lixPackageSets.latest.lix.devdoc (lixPackageSets.lix_2_93.lix.devdoc)
- lixPackageSets.latest.lix.doc (lixPackageSets.lix_2_93.lix.doc)
- lixPackageSets.latest.lix.man (lixPackageSets.lix_2_93.lix.man)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_93.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_93.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_93.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_93.nix-fast-build.dist)
- lixPackageSets.stable.colmena (lixPackageSets.lix_2_91.colmena)
- lixPackageSets.stable.nix-direnv (lixPackageSets.lix_2_91.nix-direnv)
- lixPackageSets.stable.nix-eval-jobs (lixPackageSets.lix_2_91.nix-eval-jobs)
- lixPackageSets.stable.nix-fast-build (lixPackageSets.lix_2_91.nix-fast-build)
- lixPackageSets.stable.nix-fast-build.dist (lixPackageSets.lix_2_91.nix-fast-build.dist)
- lixPackageSets.lix_2_92.colmena
- lixPackageSets.lix_2_92.lix
- lixPackageSets.lix_2_92.lix.debug
- lixPackageSets.lix_2_92.lix.dev
- lixPackageSets.lix_2_92.lix.devdoc
- lixPackageSets.lix_2_92.lix.doc
- lixPackageSets.lix_2_92.lix.man
- lixPackageSets.lix_2_92.nix-direnv
- lixPackageSets.lix_2_92.nix-eval-jobs
- lixPackageSets.lix_2_92.nix-fast-build
- lixPackageSets.lix_2_92.nix-fast-build.dist
- lsof
- magic-wormhole (python313Packages.magic-wormhole)
- magic-wormhole.dist (python313Packages.magic-wormhole.dist)
- ns-3
- owocr
- owocr.dist
- passExtensions.pass-tomb
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- python312Packages.daemonocle
- python312Packages.daemonocle.dist
- python312Packages.datalad
- python312Packages.datalad.dist
- python312Packages.foolscap
- python312Packages.foolscap.dist
- python312Packages.git-annex-adapter
- python312Packages.git-annex-adapter.dist
- python312Packages.hepmc3
- python312Packages.magic-wormhole
- python312Packages.magic-wormhole.dist
- python312Packages.mss
- python312Packages.mss.dist
- python312Packages.nodriver
- python312Packages.nodriver.dist
- python312Packages.pyscreenshot
- python312Packages.pyscreenshot.dist
- python312Packages.root
- python312Packages.txtorcon
- python312Packages.txtorcon.dist
- python313Packages.daemonocle
- python313Packages.daemonocle.dist
- python313Packages.foolscap
- python313Packages.foolscap.dist
- python313Packages.git-annex-adapter
- python313Packages.git-annex-adapter.dist
- python313Packages.hepmc3
- python313Packages.mss
- python313Packages.mss.dist
- python313Packages.nodriver
- python313Packages.nodriver.dist
- python313Packages.pyscreenshot
- python313Packages.pyscreenshot.dist
- python313Packages.root
- python313Packages.txtorcon
- python313Packages.txtorcon.dist
- root
- root.debug
- spaceFM
- tgt
- tomb
- unhide
- unhide-gui
- utterly-nord-plasma
- xfitter
- yoda-with-root
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

---

Error logs: `x86_64-linux`

datalad
<pre>        pc = ProducerConsumer(producer(), consumer, producer_future_key=lambda r: r[0], jobs=jobs)
>       assert_equal(list(pc), [0, 1, 2])

datalad/support/tests/test_parallel.py:104:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

first = [0, 2, 1], second = [0, 1, 2], msg = None

    def assert_equal(first, second, msg=None):
        if msg is None:
>           assert first == second
E           assert [0, 2, 1] == [0, 1, 2]
E
E             At index 1 diff: 2 != 1
E             Use -v to get more diff

datalad/tests/utils_pytest.py:77: AssertionError
=========================== short test summary info ============================
FAILED datalad/support/tests/test_parallel.py::test_producer_future_key[10] - assert [0, 2, 1] == [0, 1, 2]
= 1 failed, 945 passed, 64 skipped, 2 xfailed, 1 xpassed in 417.10s (0:06:57) ==</pre>

explain
<pre>libtool: compile:  gcc -g -O2 -Wall -Wextra -Wl,--as-needed -I. -c libexplain/buffer/int8.c  -fPIC -DPIC -o libexplain/buffer/.libs/int8.o
libtool --mode=compile --tag=CC gcc  -g -O2 -Wall -Wextra -Wl,--as-needed -I. -c \
	libexplain/buffer/intptr_t.c -o libexplain/buffer/intptr_t.lo
libtool: compile:  gcc -g -O2 -Wall -Wextra -Wl,--as-needed -I. -c libexplain/buffer/intptr_t.c  -fPIC -DPIC -o libexplain/buffer/.libs/intptr_t.o
libtool --mode=compile --tag=CC gcc  -g -O2 -Wall -Wextra -Wl,--as-needed -I. -c \
	libexplain/buffer/iovec.c -o libexplain/buffer/iovec.lo
libtool: compile:  gcc -g -O2 -Wall -Wextra -Wl,--as-needed -I. -c libexplain/buffer/iovec.c  -fPIC -DPIC -o libexplain/buffer/.libs/iovec.o
libtool --mode=compile --tag=CC gcc  -g -O2 -Wall -Wextra -Wl,--as-needed -I. -c \
	libexplain/buffer/ipc_perm.c -o libexplain/buffer/ipc_perm.lo
libtool: compile:  gcc -g -O2 -Wall -Wextra -Wl,--as-needed -I. -c libexplain/buffer/ipc_perm.c  -fPIC -DPIC -o libexplain/buffer/.libs/ipc_perm.o
libexplain/buffer/ipc_perm.c: In function 'explain_buffer_ipc_perm':
libexplain/buffer/ipc_perm.c:104:38: error: 'const struct ipc_perm' has no member named 'key'; did you mean '__key'?
  104 |         explain_buffer_int(sb, data->key);
      |                                      ^~~
      |                                      __key
libexplain/buffer/ipc_perm.c:128:41: error: 'const struct ipc_perm' has no member named 'seq'; did you mean '__seq'?
  128 |         explain_buffer_ushort(sb, data->seq);
      |                                         ^~~
      |                                         __seq
make: *** [Makefile:11444: libexplain/buffer/ipc_perm.lo] Error 1</pre>

lixStatic
<pre>../src/libutil/ref.hh:28:20: note: remove the '< >'
../src/libutil/ref.hh:35:21: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   35 |     explicit ref<T>(T * p)
      |                     ^
../src/libutil/ref.hh:35:21: note: remove the '< >'
[321/325] x86_64-unknown-linux-musl-g++ -Itests/unit/liblixexpr-tests.p -Itests/unit -I../tests/unit -I../tests/unit/libexpr-support -I../tests/unit/libstore-support -Isrc/libstore -I../src/libstore -Isrc/libutil -I../src/libutil -Isrc/libexpr -I../src/libexpr -Isrc/libfetchers -I../src/libfetchers -fdiagnostics-color=always -fpch-preprocess -include precompiled-headers.hh -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++2a -O2 -g -include config.h -Wno-deprecated-declarations -Wimplicit-fallthrough -Werror=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -D_GLIBCXX_ASSERTIONS=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../src=src -DGTEST_HAS_PTHREAD=1 -MD -MQ tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o -MF tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o.d -o tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o -c ../tests/unit/libexpr/error_traces.cc
In file included from ../src/libutil/types.hh:4,
                 from ../src/libexpr/symbol-table.hh:8,
                 from ../src/libexpr/value.hh:11,
                 from ../tests/unit/libexpr-support/tests/libexpr.hh:7,
                 from ../tests/unit/libexpr/error_traces.cc:4:
../src/libutil/ref.hh:28:20: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   28 |     explicit ref<T>(const std::shared_ptr<T> & p)
      |                    ^
../src/libutil/ref.hh:28:20: note: remove the '< >'
../src/libutil/ref.hh:35:21: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   35 |     explicit ref<T>(T * p)
      |                     ^
../src/libutil/ref.hh:35:21: note: remove the '< >'
ninja: build stopped: subcommand failed.</pre>

python312Packages.datalad-next
<pre>    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/a8ax4djlaybwcgsq8ndpwzl76hv5gin7-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/x1zyfp26gnxkbbspkwhh3f9n13r3z18p-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/x1zyfp26gnxkbbspkwhh3f9n13r3z18p-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
  File "/nix/store/x1zyfp26gnxkbbspkwhh3f9n13r3z18p-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
  File "/nix/store/x1zyfp26gnxkbbspkwhh3f9n13r3z18p-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
  File "<string>", line 7, in <module>
  File "/build/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/x1zyfp26gnxkbbspkwhh3f9n13r3z18p-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

x2goserver
<pre>install -m 644 man/man8/*.8           /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3//share/man/man8
install -m 644 etc/desktopsharing/settings /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3/etc/x2go/desktopsharing/
gzip -f /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3//share/man/man8/x2go*.8
install -d -m 755 /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3//share/x2go
install -d -m 755 /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3//share/x2go/x2gofeature.d
install -m 755 share/x2gofeature.d/*.features /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3//share/x2go/x2gofeature.d/
make[1]: Leaving directory '/build/x2goserver-4.1.0.3/x2goserver-desktopsharing'
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3
shrinking /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3/lib/x2go/libx2go-server-db-sqlite3-wrapper
checking for references to /build/ in /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3...
gzipping man pages under /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3/share/man/
moving /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3/sbin/* to /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3/bin
patching script interpreter paths in /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3
/nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3/lib/x2go/x2gocheckport: interpreter directive changed from "#!/bin/bash" to "/nix/store/345523198bcsdzay55pfiimkiajq6lq8-bash-interactive-5.2p37/bin/bash"
stripping (with command strip and flags -S -p) in  /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3/lib /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3/bin /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3/sbin
ERROR: noBrokenSymlinks: the symlink /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3/share/x2go/versions/VERSION.x2goserver-x2goagent points to a missing target: /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3/share/nx/VERSION.nxagent
ERROR: noBrokenSymlinks: the symlink /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3/nix/store/21s7bfzcsb481pj6msc7jp8blsz8r93q-nx-libs-3.5.99.26/lib/nx/bin/x2goagent points to a missing target: /nix/store/xi40pidmsv6n4rr04h3a5bcby6dyiqps-x2goserver-4.1.0.3/nix/store/21s7bfzcsb481pj6msc7jp8blsz8r93q-nx-libs-3.5.99.26/lib/nx/bin/nxagent
ERROR: noBrokenSymlinks: found 2 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
