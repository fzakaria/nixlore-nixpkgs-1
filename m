From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.99.4 -> 4.99.5
Date: Thu, 03 Jul 2025 12:17:18 +0000
Message-ID: <421465.c3032053005@nixpkgs.nixlore.dev>
In-Reply-To: <421465@nixpkgs.nixlore.dev>
References: <421465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421465#issuecomment-3032053005
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421465`
Commit: `e862646fc1bb6d88a750f3692ce5428104b80fb1`

---
### `x86_64-linux`

  :x: 35 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- explain
- explain.bin
- explain.dev
- explain.doc
- explain.man
- ledfx
- ledfx.dist
- lixStatic
- lixStatic.dev
- owocr
- owocr.dist
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.mss
- python312Packages.mss.dist
- python312Packages.nodriver
- python312Packages.nodriver.dist
- python312Packages.pyscreenshot
- python312Packages.pyscreenshot.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.mss
- python313Packages.mss.dist
- python313Packages.nodriver
- python313Packages.nodriver.dist
- python313Packages.pyscreenshot
- python313Packages.pyscreenshot.dist
- x2goserver
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

  :white_check_mark: 138 packages built:

- argus
- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- dyndnsc
- dyndnsc.dist
- ecryptfs
- enpass
- git-annex
- git-annex-metadata-gui
- git-annex-metadata-gui.dist
- git-annex.doc
- handheld-daemon
- handheld-daemon.dist
- hepmc3
- herwig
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
- lix
- lix.debug
- lix.dev
- lix.devdoc
- lix.doc
- lix.man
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
- lixPackageSets.latest.colmena
- lixPackageSets.latest.lix
- lixPackageSets.latest.lix.debug
- lixPackageSets.latest.lix.dev
- lixPackageSets.latest.lix.devdoc
- lixPackageSets.latest.lix.doc
- lixPackageSets.latest.lix.man
- lixPackageSets.latest.nix-direnv
- lixPackageSets.latest.nix-eval-jobs
- lixPackageSets.latest.nix-fast-build
- lixPackageSets.latest.nix-fast-build.dist
- lixPackageSets.lix_2_91.colmena
- lixPackageSets.lix_2_91.nix-direnv
- lixPackageSets.lix_2_91.nix-eval-jobs
- lixPackageSets.lix_2_91.nix-fast-build
- lixPackageSets.lix_2_91.nix-fast-build.dist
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
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.magic-wormhole
- python312Packages.magic-wormhole.dist
- python312Packages.rivet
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
- rivet (python313Packages.rivet)
- python313Packages.root
- python313Packages.txtorcon
- python313Packages.txtorcon.dist
- root
- root.debug
- spaceFM
- tgt
- thepeg
- tomb
- unhide
- unhide-gui
- utterly-nord-plasma
- xfitter
- yoda-with-root

---

Error logs: `x86_64-linux`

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
[322/325] x86_64-unknown-linux-musl-g++ -Itests/unit/liblixexpr-tests.p -Itests/unit -I../tests/unit -I../tests/unit/libexpr-support -I../tests/unit/libstore-support -Isrc/libstore -I../src/libstore -Isrc/libutil -I../src/libutil -Isrc/libexpr -I../src/libexpr -Isrc/libfetchers -I../src/libfetchers -fdiagnostics-color=always -fpch-preprocess -include precompiled-headers.hh -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++2a -O2 -g -include config.h -Wno-deprecated-declarations -Wimplicit-fallthrough -Werror=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -D_GLIBCXX_ASSERTIONS=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../src=src -DGTEST_HAS_PTHREAD=1 -MD -MQ tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o -MF tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o.d -o tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o -c ../tests/unit/libexpr/error_traces.cc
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
  File "/nix/store/x9iqcy7qqm0w2s3dmr28dw02sxxy7296-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v6zr0v80z1i73fv844am95blkwa01y7d-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v6zr0v80z1i73fv844am95blkwa01y7d-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
  File "/nix/store/v6zr0v80z1i73fv844am95blkwa01y7d-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
  File "/nix/store/v6zr0v80z1i73fv844am95blkwa01y7d-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
  File "<string>", line 7, in <module>
  File "/build/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/v6zr0v80z1i73fv844am95blkwa01y7d-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python312Packages.mss
<pre>
        self._handles.display = self.xlib.XOpenDisplay(display)
        if not self._handles.display:
            msg = f"Unable to open display: {display!r}."
>           raise ScreenShotError(msg)
E           mss.exception.ScreenShotError: Unable to open display: b':0'.

__class__  = <class 'mss.linux.MSS'>
display    = b':0'
kwargs     = {'display': ':0', 'with_cursor': True}
msg        = "Unable to open display: b':0'."
self       = <mss.linux.MSS object at 0x7ffff47e2aa0>

src/mss/linux.py:319: ScreenShotError
=========================== short test summary info ============================
FAILED src/tests/test_find_monitors.py::test_keys_monitor_1 - mss.exception.ScreenShotError: Unable to open display: b':99'.
FAILED src/tests/test_get_pixels.py::test_grab_monitor - mss.exception.ScreenShotError: Unable to open display: b':99'.
FAILED src/tests/test_gnu_linux.py::test_missing_fast_function_for_monitor_details_retrieval - mss.exception.ScreenShotError: Unable to open display: b':0'.
FAILED src/tests/test_gnu_linux.py::test_with_cursor - mss.exception.ScreenShotError: Unable to open display: b':0'.
============ 4 failed, 55 passed, 10 skipped, 7 deselected in 4.59s ============</pre>

python313Packages.datalad-next
<pre>  File "/nix/store/hv8xyk68b48ybj912m3a3kz904s0djas-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File "/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 7, in <module>
  File "/build/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.mss
<pre>        self._handles.original_error_handler = self.xlib.XSetErrorHandler(_error_handler)

        self._handles.display = self.xlib.XOpenDisplay(display)
        if not self._handles.display:
            msg = f"Unable to open display: {display!r}."
>           raise ScreenShotError(msg)
E           mss.exception.ScreenShotError: Unable to open display: b':0'.

__class__  = <class 'mss.linux.MSS'>
display    = b':0'
kwargs     = {'display': ':0', 'with_cursor': True}
msg        = "Unable to open display: b':0'."
self       = <mss.linux.MSS object at 0x7ffff5966080>

src/mss/linux.py:319: ScreenShotError
=========================== short test summary info ============================
FAILED src/tests/test_find_monitors.py::test_keys_aio - mss.exception.ScreenShotError: Unable to open display: b':99'.
FAILED src/tests/test_get_pixels.py::test_grab_monitor - mss.exception.ScreenShotError: Unable to open display: b':99'.
FAILED src/tests/test_gnu_linux.py::test_with_cursor - mss.exception.ScreenShotError: Unable to open display: b':0'.
============ 3 failed, 56 passed, 10 skipped, 7 deselected in 9.27s ============</pre>

x2goserver
<pre>install -m 644 VERSION.x2goserver-desktopsharing     /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3//share/x2go/versions/
install -m 644 etc/desktopsharing/settings /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3/etc/x2go/desktopsharing/
gzip -f /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3//share/man/man8/x2go*.8
install -d -m 755 /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3//share/x2go
install -d -m 755 /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3//share/x2go/x2gofeature.d
install -m 755 share/x2gofeature.d/*.features /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3//share/x2go/x2gofeature.d/
make[1]: Leaving directory '/build/x2goserver-4.1.0.3/x2goserver-desktopsharing'
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3
shrinking /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3/lib/x2go/libx2go-server-db-sqlite3-wrapper
checking for references to /build/ in /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3...
gzipping man pages under /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3/share/man/
�               moving /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3/sbin/* to /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3/bin
patching script interpreter paths in /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3
/nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3/lib/x2go/x2gocheckport: interpreter directive changed from "#!/bin/bash" to "/nix/store/94lg0shvsfc845zy8gnflvpqxxiyijbz-bash-interactive-5.2p37/bin/bash"
stripping (with command strip and flags -S -p) in  /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3/lib /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3/bin /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3/sbin
ERROR: noBrokenSymlinks: the symlink /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3/share/x2go/versions/VERSION.x2goserver-x2goagent points to a missing target: /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3/share/nx/VERSION.nxagent
ERROR: noBrokenSymlinks: the symlink /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3/nix/store/d940dn9zhy14k31x3jg3b2130lsxrnn7-nx-libs-3.5.99.26/lib/nx/bin/x2goagent points to a missing target: /nix/store/dhkg2kqzgzpd826aln03fdwqppccbvin-x2goserver-4.1.0.3/nix/store/d940dn9zhy14k31x3jg3b2130lsxrnn7-nx-libs-3.5.99.26/lib/nx/bin/nxagent
ERROR: noBrokenSymlinks: found 2 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
