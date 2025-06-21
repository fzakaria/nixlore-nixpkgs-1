From: "folospior" <folospior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.13-lxml-html-clean
Date: Sat, 21 Jun 2025 10:07:22 +0000
Message-ID: <418689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418689
X-GitHub-Login: folospior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build `nixpkgs#python313Packages.lxml-html-clean`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300664683

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing unittest-check-hook
Using unittestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/w4hccj5hrz1mm1zichn9fgqkb1gfhngy-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
running egg_info
creating lxml_html_clean.egg-info
writing lxml_html_clean.egg-info/PKG-INFO
writing dependency_links to lxml_html_clean.egg-info/dependency_links.txt
writing requirements to lxml_html_clean.egg-info/requires.txt
writing top-level names to lxml_html_clean.egg-info/top_level.txt
writing manifest file 'lxml_html_clean.egg-info/SOURCES.txt'
reading manifest file 'lxml_html_clean.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE.txt'
writing manifest file 'lxml_html_clean.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
running bdist_wheel
running build
running build_py
creating build/lib/lxml_html_clean
copying lxml_html_clean/__init__.py -> build/lib/lxml_html_clean
copying lxml_html_clean/clean.py -> build/lib/lxml_html_clean
copying lxml_html_clean/clean.pyi -> build/lib/lxml_html_clean
copying lxml_html_clean/__init__.pyi -> build/lib/lxml_html_clean
copying lxml_html_clean/py.typed -> build/lib/lxml_html_clean
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/lxml_html_clean
copying build/lib/lxml_html_clean/clean.pyi -> build/bdist.linux-x86_64/wheel/./lxml_html_clean
copying build/lib/lxml_html_clean/__init__.pyi -> build/bdist.linux-x86_64/wheel/./lxml_html_clean
copying build/lib/lxml_html_clean/__init__.py -> build/bdist.linux-x86_64/wheel/./lxml_html_clean
copying build/lib/lxml_html_clean/clean.py -> build/bdist.linux-x86_64/wheel/./lxml_html_clean
copying build/lib/lxml_html_clean/py.typed -> build/bdist.linux-x86_64/wheel/./lxml_html_clean
running install_egg_info
running egg_info
writing lxml_html_clean.egg-info/PKG-INFO
writing dependency_links to lxml_html_clean.egg-info/dependency_links.txt
writing requirements to lxml_html_clean.egg-info/requires.txt
writing top-level names to lxml_html_clean.egg-info/top_level.txt
reading manifest file 'lxml_html_clean.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE.txt'
writing manifest file 'lxml_html_clean.egg-info/SOURCES.txt'
Copying lxml_html_clean.egg-info to build/bdist.linux-x86_64/wheel/./lxml_html_clean-0.4.2-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/lxml_html_clean-0.4.2.dist-info/WHEEL
creating '/build/source/dist/.tmp-k2_pv5it/lxml_html_clean-0.4.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'lxml_html_clean/__init__.py'
adding 'lxml_html_clean/__init__.pyi'
adding 'lxml_html_clean/clean.py'
adding 'lxml_html_clean/clean.pyi'
adding 'lxml_html_clean/py.typed'
adding 'lxml_html_clean-0.4.2.dist-info/licenses/LICENSE.txt'
adding 'lxml_html_clean-0.4.2.dist-info/METADATA'
adding 'lxml_html_clean-0.4.2.dist-info/WHEEL'
adding 'lxml_html_clean-0.4.2.dist-info/top_level.txt'
adding 'lxml_html_clean-0.4.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mlxml_html_clean-0.4.2-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lxml_html_clean-0.4.2-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed lxml_html_clean-0.4.2-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/vf5qcb7sasjvb1b1fawx3hlsygal6h2j-python3.13-lxml-html-clean-0.4.2
checking for references to /build/ in /nix/store/vf5qcb7sasjvb1b1fawx3hlsygal6h2j-python3.13-lxml-html-clean-0.4.2...
patching script interpreter paths in /nix/store/vf5qcb7sasjvb1b1fawx3hlsygal6h2j-python3.13-lxml-html-clean-0.4.2
stripping (with command strip and flags -S -p) in  /nix/store/vf5qcb7sasjvb1b1fawx3hlsygal6h2j-python3.13-lxml-html-clean-0.4.2/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/vlwg0hqb5xzg63skdqdkfw71c9bq5ll9-python3.13-lxml-html-clean-0.4.2-dist
checking for references to /build/ in /nix/store/vlwg0hqb5xzg63skdqdkfw71c9bq5ll9-python3.13-lxml-html-clean-0.4.2-dist...
patching script interpreter paths in /nix/store/vlwg0hqb5xzg63skdqdkfw71c9bq5ll9-python3.13-lxml-html-clean-0.4.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: lxml_html_clean
Running phase: unittestCheckPhase
@nix { "action": "setPhase", "phase": "unittestCheckPhase" }
Executing unittestCheckPhase
unittest flags: ''
.......F.FF...s.............
======================================================================
FAIL: test_host_whitelist_invalid (tests.test_clean.CleanerTest.test_host_whitelist_invalid)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/test_clean.py", line 343, in test_host_whitelist_invalid
    self.assertEqual(expected, cleaner.clean_html(html))
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: '<div></div>' != '<div>&lt;/div&gt;</div>'
- <div></div>
+ <div>&lt;/div&gt;</div>


======================================================================
FAIL: test_host_whitelist_sneaky_userinfo (tests.test_clean.CleanerTest.test_host_whitelist_sneaky_userinfo)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/test_clean.py", line 350, in test_host_whitelist_sneaky_userinfo
    self.assertEqual(expected, cleaner.clean_html(html))
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: '<div></div>' != '<div>&lt;/div&gt;</div>'
- <div></div>
+ <div>&lt;/div&gt;</div>


======================================================================
FAIL: test_host_whitelist_valid (tests.test_clean.CleanerTest.test_host_whitelist_valid)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/test_clean.py", line 337, in test_host_whitelist_valid
    self.assertEqual(expected, cleaner.clean_html(html))
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: '<div><iframe src="https://example.com/page"></iframe></div>' != '<div><iframe src="https://example.com/page">&lt;/div&gt;</iframe></div>'
- <div><iframe src="https://example.com/page"></iframe></div>
+ <div><iframe src="https://example.com/page">&lt;/div&gt;</iframe></div>
?                                             ++++++++++++


----------------------------------------------------------------------
Ran 28 tests in 0.033s

FAILED (failures=3, skipped=1)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250619.08f2208`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`

### Notify maintainers

@fabaff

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418689
