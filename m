From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] materialx: 1.38.10 -> 1.39.3, openimageio_2: unpin and drop, robin-map: 1.3.0 -> 1.4.0
Date: Thu, 24 Jul 2025 17:16:28 +0000
Message-ID: <423590.c3114242785@nixpkgs.nixlore.dev>
In-Reply-To: <423590@nixpkgs.nixlore.dev>
References: <423590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423590#issuecomment-3114242785
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423590`
Commit: `41221c2fe992e3014a64556531621fc090ad5341`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- sogo
- sope

  :x: 10 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- unblob
- unblob.dist

  :white_check_mark: 83 packages built:

- azahar
- bazarr
- blender
- blender-hip
- blendfarm
- bookworm
- bottles
- bottles-unwrapped
- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- dynarmic
- embree
- embree2
- exhibit
- f3d
- f3d.man
- f3d_egl
- f3d_egl.man
- facetimehd-calibration
- gnustep-back
- gnustep-base
- gnustep-base.dev
- gnustep-base.lib
- gnustep-gui
- gnustep-libobjc
- gnustep-make
- gnustep-systempreferences
- gorm
- gpupad
- gworkspace
- hopper
- libsForQt5.ark (plasma5Packages.ark)
- libsForQt5.ark.dev (plasma5Packages.ark.dev)
- materialx (python313Packages.materialx)
- meshlab
- meshlab-unstable
- olive-editor
- openimageio
- openimageio.bin
- openimageio.dev
- openimageio.doc
- openusd
- openvpn-auth-ldap
- osl
- owl-compositor
- patool (python313Packages.patool)
- patool.dist (python313Packages.patool.dist)
- pikopixel
- portmod
- portmod.dist
- projectcenter
- python312Packages.datalad
- python312Packages.datalad.dist
- python312Packages.embreex
- python312Packages.embreex.dist
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.f3d_egl
- python312Packages.f3d_egl.man
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.materialx
- python312Packages.openusd
- python312Packages.patool
- python312Packages.patool.dist
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python312Packages.pyunpack
- python312Packages.pyunpack.dist
- python313Packages.embreex
- python313Packages.embreex.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.f3d_egl
- python313Packages.f3d_egl.man
- python313Packages.openusd
- python313Packages.pyunpack
- python313Packages.pyunpack.dist
- robin-map
- shadps4
- unar
- unrar-wrapper
- unrar-wrapper.dist
- xarchiver

---

Error logs: `x86_64-linux`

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

python313Packages.datalad-next
<pre>  File "/nix/store/jc7b1c2p15vim5pmcqngzadf9kpj8yil-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File "/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 7, in <module>
  File "/build/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

unblob
<pre>INFO     unblob.sandbox.sandbox_impl:linux.rs:101 Activated FS access restrictions; rules=[Read("/"), ReadWrite("/dev/shm"), ReadWrite("/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_y0"), MakeDir("/build/pytest-of-nixbld/pytest-0"), ReadWrite("/dev/null"), ReadWrite("/build/source")], status=PartiallyEnforced
INFO     unblob.sandbox.sandbox_impl:linux.rs:101 Activated FS access restrictions; rules=[Read("/"), ReadWrite("/dev/shm"), ReadWrite("/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_y0"), MakeDir("/build/pytest-of-nixbld/pytest-0"), ReadWrite("/dev/null"), ReadWrite("/build/source")], status=PartiallyEnforced
INFO     unblob.sandbox.sandbox_impl:linux.rs:101 Activated FS access restrictions; rules=[Read("/"), ReadWrite("/dev/shm"), ReadWrite("/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_y0"), MakeDir("/build/pytest-of-nixbld/pytest-0"), ReadWrite("/dev/null"), ReadWrite("/build/source")], status=PartiallyEnforced
INFO     unblob.sandbox.sandbox_impl:linux.rs:101 Activated FS access restrictions; rules=[Read("/"), ReadWrite("/dev/shm"), ReadWrite("/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_y0"), MakeDir("/build/pytest-of-nixbld/pytest-0"), ReadWrite("/dev/null"), ReadWrite("/build/source")], status=PartiallyEnforced
INFO     unblob.sandbox.sandbox_impl:linux.rs:101 Activated FS access restrictions; rules=[Read("/"), ReadWrite("/dev/shm"), ReadWrite("/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_y0"), MakeDir("/build/pytest-of-nixbld/pytest-0"), ReadWrite("/dev/null"), ReadWrite("/build/source")], status=PartiallyEnforced
INFO     unblob.sandbox.sandbox_impl:linux.rs:101 Activated FS access restrictions; rules=[Read("/"), ReadWrite("/dev/shm"), ReadWrite("/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_y0"), MakeDir("/build/pytest-of-nixbld/pytest-0"), ReadWrite("/dev/null"), ReadWrite("/build/source")], status=PartiallyEnforced
INFO     unblob.sandbox.sandbox_impl:linux.rs:101 Activated FS access restrictions; rules=[Read("/"), ReadWrite("/dev/shm"), ReadWrite("/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_y0"), MakeDir("/build/pytest-of-nixbld/pytest-0"), ReadWrite("/dev/null"), ReadWrite("/build/source")], status=PartiallyEnforced
INFO     unblob.sandbox.sandbox_impl:linux.rs:101 Activated FS access restrictions; rules=[Read("/"), ReadWrite("/dev/shm"), ReadWrite("/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_y0"), MakeDir("/build/pytest-of-nixbld/pytest-0"), ReadWrite("/dev/null"), ReadWrite("/build/source")], status=PartiallyEnforced
INFO     unblob.sandbox.sandbox_impl:linux.rs:101 Activated FS access restrictions; rules=[Read("/"), ReadWrite("/dev/shm"), ReadWrite("/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_y0"), MakeDir("/build/pytest-of-nixbld/pytest-0"), ReadWrite("/dev/null"), ReadWrite("/build/source")], status=PartiallyEnforced
INFO     unblob.sandbox.sandbox_impl:linux.rs:101 Activated FS access restrictions; rules=[Read("/"), ReadWrite("/dev/shm"), ReadWrite("/build/pytest-of-nixbld/pytest-0/test_all_handlers_filesystem_y0"), MakeDir("/build/pytest-of-nixbld/pytest-0"), ReadWrite("/dev/null"), ReadWrite("/build/source")], status=PartiallyEnforced
=============================== warnings summary ===============================
tests/test_handlers.py: 31008 warnings
  /nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=1642) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_handlers.py::test_all_handlers[filesystem.romfs] - AssertionError: Unexpected error reports
FAILED tests/test_handlers.py::test_all_handlers[filesystem.yaffs] - AssertionError: Unexpected error reports
= 2 failed, 946 passed, 1 skipped, 1 deselected, 31008 warnings in 176.84s (0:02:56) =</pre>
