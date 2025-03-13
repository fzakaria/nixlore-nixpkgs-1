From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.click-option-group
Date: Thu, 13 Mar 2025 19:49:56 +0000
Message-ID: <389624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389624
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix-build -A python312Packages.click-option-group`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/292374116

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/kqbai2wcjwwifns55bfpzm6fmmzcxdvs-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_click_option_group.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
setup.py build flags: ''
running bdist_wheel
running build
running build_py
creating build/lib/click_option_group
copying click_option_group/_version.py -> build/lib/click_option_group
copying click_option_group/_helpers.py -> build/lib/click_option_group
copying click_option_group/_decorators.py -> build/lib/click_option_group
copying click_option_group/_core.py -> build/lib/click_option_group
copying click_option_group/__init__.py -> build/lib/click_option_group
running egg_info
creating click_option_group.egg-info
writing click_option_group.egg-info/PKG-INFO
writing dependency_links to click_option_group.egg-info/dependency_links.txt
writing requirements to click_option_group.egg-info/requires.txt
writing top-level names to click_option_group.egg-info/top_level.txt
writing manifest file 'click_option_group.egg-info/SOURCES.txt'
reading manifest file 'click_option_group.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'click_option_group.egg-info/SOURCES.txt'
copying click_option_group/py.typed -> build/lib/click_option_group
/nix/store/49hg6cgj179pabdiyjy23yz3byw6axi0-python3.13-setuptools-75.8.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:79: SetuptoolsDeprecationWarning: setup.py install is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` directly.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
        ********************************************************************************

!!
  self.initialize_options()
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/click_option_group
copying build/lib/click_option_group/py.typed -> build/bdist.linux-x86_64/wheel/./click_option_group
copying build/lib/click_option_group/__init__.py -> build/bdist.linux-x86_64/wheel/./click_option_group
copying build/lib/click_option_group/_core.py -> build/bdist.linux-x86_64/wheel/./click_option_group
copying build/lib/click_option_group/_decorators.py -> build/bdist.linux-x86_64/wheel/./click_option_group
copying build/lib/click_option_group/_helpers.py -> build/bdist.linux-x86_64/wheel/./click_option_group
copying build/lib/click_option_group/_version.py -> build/bdist.linux-x86_64/wheel/./click_option_group
running install_egg_info
Copying click_option_group.egg-info to build/bdist.linux-x86_64/wheel/./click_option_group-0.5.6-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/click_option_group-0.5.6.dist-info/WHEEL
creating 'dist/click_option_group-0.5.6-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'click_option_group/__init__.py'
adding 'click_option_group/_core.py'
adding 'click_option_group/_decorators.py'
adding 'click_option_group/_helpers.py'
adding 'click_option_group/_version.py'
adding 'click_option_group/py.typed'
adding 'click_option_group-0.5.6.dist-info/LICENSE'
adding 'click_option_group-0.5.6.dist-info/METADATA'
adding 'click_option_group-0.5.6.dist-info/WHEEL'
adding 'click_option_group-0.5.6.dist-info/top_level.txt'
adding 'click_option_group-0.5.6.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed click_option_group-0.5.6-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/q1zibv3jp0wja6z29ja3pr6h09g1qqa0-python3.13-click-option-group-0.5.6
checking for references to /build/ in /nix/store/q1zibv3jp0wja6z29ja3pr6h09g1qqa0-python3.13-click-option-group-0.5.6...
patching script interpreter paths in /nix/store/q1zibv3jp0wja6z29ja3pr6h09g1qqa0-python3.13-click-option-group-0.5.6
stripping (with command strip and flags -S -p) in  /nix/store/q1zibv3jp0wja6z29ja3pr6h09g1qqa0-python3.13-click-option-group-0.5.6/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/grs80d1528y8hkg3xzj6imw7bc738fqj-python3.13-click-option-group-0.5.6-dist
checking for references to /build/ in /nix/store/grs80d1528y8hkg3xzj6imw7bc738fqj-python3.13-click-option-group-0.5.6-dist...
patching script interpreter paths in /nix/store/grs80d1528y8hkg3xzj6imw7bc738fqj-python3.13-click-option-group-0.5.6-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: click_option_group
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.2, pytest-8.3.4, pluggy-1.5.0
rootdir: /build/source
collected 31 items                                                             

tests/test_click_option_group.py ...F...........................         [100%]

=================================== FAILURES ===================================
______________________ test_missing_group_decl_first_api _______________________

runner = <click.testing.CliRunner object at 0x7ffff686fed0>

    def test_missing_group_decl_first_api(runner):
        @click.command()
        @click.option('--hello1')
        @optgroup.option('--foo')
        @optgroup.option('--bar')
        @click.option('--hello2')
        def cli(**params):
            pass
    
        result = runner.invoke(cli, ['--help'])
    
>       assert result.exception
E       assert None
E        +  where None = <Result okay>.exception

tests/test_click_option_group.py:111: AssertionError
=========================== short test summary info ============================
FAILED tests/test_click_option_group.py::test_missing_group_decl_first_api - assert None
========================= 1 failed, 30 passed in 0.20s =========================
```
### Additional context

This breaks semgrep.

Broken upstream: https://github.com/click-contrib/click-option-group/issues/65 → https://github.com/pallets/click/pull/2844

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250306.10069ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/nix/store/xq5rfjj1z2r8yx338arajg5vwsxh1fri-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389624
