From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python2.7-wheel
Date: Sat, 18 Nov 2023 12:31:45 +0000
Message-ID: <268297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268297
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. Try to `nixos-rebuild` or `home-manager switch` a system including yadm with current nixos-unstable nixpkgs version.

### Build log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/3dki8ikais8yg1npyrznzd39vpg66d79-wheel-0.37.1-source
source root is wheel-0.37.1-source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file wheel-0.37.1-source/tox.ini
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/wheel
copying src/wheel/__init__.py -> build/lib/wheel
copying src/wheel/__main__.py -> build/lib/wheel
copying src/wheel/bdist_wheel.py -> build/lib/wheel
copying src/wheel/macosx_libfile.py -> build/lib/wheel
copying src/wheel/metadata.py -> build/lib/wheel
copying src/wheel/pkginfo.py -> build/lib/wheel
copying src/wheel/util.py -> build/lib/wheel
copying src/wheel/wheelfile.py -> build/lib/wheel
creating build/lib/wheel/cli
copying src/wheel/cli/__init__.py -> build/lib/wheel/cli
copying src/wheel/cli/pack.py -> build/lib/wheel/cli
copying src/wheel/cli/unpack.py -> build/lib/wheel/cli
copying src/wheel/cli/convert.py -> build/lib/wheel/cli
creating build/lib/wheel/vendored
copying src/wheel/vendored/__init__.py -> build/lib/wheel/vendored
creating build/lib/wheel/vendored/packaging
copying src/wheel/vendored/packaging/__init__.py -> build/lib/wheel/vendored/packaging
copying src/wheel/vendored/packaging/_typing.py -> build/lib/wheel/vendored/packaging
copying src/wheel/vendored/packaging/tags.py -> build/lib/wheel/vendored/packaging
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/wheel
copying build/lib/wheel/__init__.py -> build/bdist.linux-x86_64/wheel/wheel
copying build/lib/wheel/__main__.py -> build/bdist.linux-x86_64/wheel/wheel
copying build/lib/wheel/bdist_wheel.py -> build/bdist.linux-x86_64/wheel/wheel
copying build/lib/wheel/macosx_libfile.py -> build/bdist.linux-x86_64/wheel/wheel
copying build/lib/wheel/metadata.py -> build/bdist.linux-x86_64/wheel/wheel
copying build/lib/wheel/pkginfo.py -> build/bdist.linux-x86_64/wheel/wheel
copying build/lib/wheel/util.py -> build/bdist.linux-x86_64/wheel/wheel
copying build/lib/wheel/wheelfile.py -> build/bdist.linux-x86_64/wheel/wheel
creating build/bdist.linux-x86_64/wheel/wheel/cli
copying build/lib/wheel/cli/__init__.py -> build/bdist.linux-x86_64/wheel/wheel/cli
copying build/lib/wheel/cli/pack.py -> build/bdist.linux-x86_64/wheel/wheel/cli
copying build/lib/wheel/cli/unpack.py -> build/bdist.linux-x86_64/wheel/wheel/cli
copying build/lib/wheel/cli/convert.py -> build/bdist.linux-x86_64/wheel/wheel/cli
creating build/bdist.linux-x86_64/wheel/wheel/vendored
copying build/lib/wheel/vendored/__init__.py -> build/bdist.linux-x86_64/wheel/wheel/vendored
creating build/bdist.linux-x86_64/wheel/wheel/vendored/packaging
copying build/lib/wheel/vendored/packaging/__init__.py -> build/bdist.linux-x86_64/wheel/wheel/vendored/packaging
copying build/lib/wheel/vendored/packaging/_typing.py -> build/bdist.linux-x86_64/wheel/wheel/vendored/packaging
copying build/lib/wheel/vendored/packaging/tags.py -> build/bdist.linux-x86_64/wheel/wheel/vendored/packaging
running install_egg_info
running egg_info
creating src/wheel.egg-info
writing requirements to src/wheel.egg-info/requires.txt
writing src/wheel.egg-info/PKG-INFO
writing top-level names to src/wheel.egg-info/top_level.txt
writing dependency_links to src/wheel.egg-info/dependency_links.txt
writing entry points to src/wheel.egg-info/entry_points.txt
writing manifest file 'src/wheel.egg-info/SOURCES.txt'
reading manifest file 'src/wheel.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching '*.dynlib' under directory 'tests'
no previously-included directories found matching 'tests/testdata/*/build'
no previously-included directories found matching 'tests/testdata/*/dist'
no previously-included directories found matching 'tests/testdata/*/*.egg-info'
writing manifest file 'src/wheel.egg-info/SOURCES.txt'
Copying src/wheel.egg-info to build/bdist.linux-x86_64/wheel/wheel-0.37.1-py2.7.egg-info
running install_scripts
adding license file "LICENSE.txt" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/wheel-0.37.1.dist-info/WHEEL
creating 'dist/wheel-0.37.1-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'wheel/__init__.py'
adding 'wheel/__main__.py'
adding 'wheel/bdist_wheel.py'
adding 'wheel/macosx_libfile.py'
adding 'wheel/metadata.py'
adding 'wheel/pkginfo.py'
adding 'wheel/util.py'
adding 'wheel/wheelfile.py'
adding 'wheel/cli/__init__.py'
adding 'wheel/cli/convert.py'
adding 'wheel/cli/pack.py'
adding 'wheel/cli/unpack.py'
adding 'wheel/vendored/__init__.py'
adding 'wheel/vendored/packaging/__init__.py'
adding 'wheel/vendored/packaging/_typing.py'
adding 'wheel/vendored/packaging/tags.py'
adding 'wheel-0.37.1.dist-info/LICENSE.txt'
adding 'wheel-0.37.1.dist-info/METADATA'
adding 'wheel-0.37.1.dist-info/WHEEL'
adding 'wheel-0.37.1.dist-info/entry_points.txt'
adding 'wheel-0.37.1.dist-info/top_level.txt'
adding 'wheel-0.37.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/wheel-0.37.1-source/dist /build/wheel-0.37.1-source
[33mDEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. pip 21.0 will drop support for Python 2.7 in January 2021. More details about Python 2 support in pip can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support pip 21.0 will remove support for this functionality.[0m
Processing ./wheel-0.37.1-py2.py3-none-any.whl
Installing collected packages: wheel
Successfully installed wheel-0.37.1
/build/wheel-0.37.1-source
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mfmj7m941b9vyccljic6c52nsfnd42b6-python2.7-wheel-0.37.1
checking for references to /build/ in /nix/store/mfmj7m941b9vyccljic6c52nsfnd42b6-python2.7-wheel-0.37.1...
patching script interpreter paths in /nix/store/mfmj7m941b9vyccljic6c52nsfnd42b6-python2.7-wheel-0.37.1
stripping (with command strip and flags -S -p) in  /nix/store/mfmj7m941b9vyccljic6c52nsfnd42b6-python2.7-wheel-0.37.1/lib /nix/store/mfmj7m941b9vyccljic6c52nsfnd42b6-python2.7-wheel-0.37.1/bin
Rewriting #!/nix/store/sg8jaxzkipg3kyahi2n3v8zw83ydx6gx-python-2.7.18.7/bin/python2.7 to #!/nix/store/sg8jaxzkipg3kyahi2n3v8zw83ydx6gx-python-2.7.18.7
wrapping `/nix/store/mfmj7m941b9vyccljic6c52nsfnd42b6-python2.7-wheel-0.37.1/bin/wheel'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
  File "/nix/store/qzdnf36li7zrnr95dhpc1w1i61ifw4s6-catch_conflicts.py", line 16
    f"{dist._normalized_name} {dist.version} ({dist._path})"
                                                           ^
SyntaxError: invalid syntax

```
### Additional context

This issue seems to be preventing the build of resholve which prevents the  build of  yadm, which is how I came upon the issue.

### Notify maintainers

@siriobalmelli @abathur

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.11 (Tapir), 23.11.20231117.c757e9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/rj6pqzx66pliiwdfk2wjnnlk40rm3mpd-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268297
