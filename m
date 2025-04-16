From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.gcp-storage-emulator
Date: Wed, 16 Apr 2025 07:29:00 +0000
Message-ID: <399095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399095
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/nixos-unstable-small#python312Packages.gcp-storage-emulator`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/294509803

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
Sourcing pytest-check-hook
/nix/store/9s2agd3z7ca3iylgfhslh73wp5z757lf-pytest-check-hook/nix-support/setup-hook: line 41: warning: command substitution: 1 unterminated here-document
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/avb21sxdv9jrdnmija2fhwkw1hmxqkk0-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_text.txt"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/d0wvb8k77xziy2zmlmp02wpdxxn51w11-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: BSD License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating src/gcp_storage_emulator.egg-info
writing src/gcp_storage_emulator.egg-info/PKG-INFO
writing dependency_links to src/gcp_storage_emulator.egg-info/dependency_links.txt
writing entry points to src/gcp_storage_emulator.egg-info/entry_points.txt
writing requirements to src/gcp_storage_emulator.egg-info/requires.txt
writing top-level names to src/gcp_storage_emulator.egg-info/top_level.txt
writing manifest file 'src/gcp_storage_emulator.egg-info/SOURCES.txt'
reading manifest file 'src/gcp_storage_emulator.egg-info/SOURCES.txt'
adding license file 'LICENCE.md'
writing manifest file 'src/gcp_storage_emulator.egg-info/SOURCES.txt'
* Building wheel...
/nix/store/d0wvb8k77xziy2zmlmp02wpdxxn51w11-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: BSD License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib/gcp_storage_emulator
copying src/gcp_storage_emulator/storage.py -> build/lib/gcp_storage_emulator
copying src/gcp_storage_emulator/settings.py -> build/lib/gcp_storage_emulator
copying src/gcp_storage_emulator/server.py -> build/lib/gcp_storage_emulator
copying src/gcp_storage_emulator/exceptions.py -> build/lib/gcp_storage_emulator
copying src/gcp_storage_emulator/__main__.py -> build/lib/gcp_storage_emulator
copying src/gcp_storage_emulator/__init__.py -> build/lib/gcp_storage_emulator
creating build/lib/gcp_storage_emulator/handlers
copying src/gcp_storage_emulator/handlers/objects.py -> build/lib/gcp_storage_emulator/handlers
copying src/gcp_storage_emulator/handlers/buckets.py -> build/lib/gcp_storage_emulator/handlers
copying src/gcp_storage_emulator/handlers/__init__.py -> build/lib/gcp_storage_emulator/handlers
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/gcp_storage_emulator
creating build/bdist.linux-x86_64/wheel/gcp_storage_emulator/handlers
copying build/lib/gcp_storage_emulator/handlers/__init__.py -> build/bdist.linux-x86_64/wheel/./gcp_storage_emulator/handlers
copying build/lib/gcp_storage_emulator/handlers/buckets.py -> build/bdist.linux-x86_64/wheel/./gcp_storage_emulator/handlers
copying build/lib/gcp_storage_emulator/handlers/objects.py -> build/bdist.linux-x86_64/wheel/./gcp_storage_emulator/handlers
copying build/lib/gcp_storage_emulator/__init__.py -> build/bdist.linux-x86_64/wheel/./gcp_storage_emulator
copying build/lib/gcp_storage_emulator/__main__.py -> build/bdist.linux-x86_64/wheel/./gcp_storage_emulator
copying build/lib/gcp_storage_emulator/exceptions.py -> build/bdist.linux-x86_64/wheel/./gcp_storage_emulator
copying build/lib/gcp_storage_emulator/server.py -> build/bdist.linux-x86_64/wheel/./gcp_storage_emulator
copying build/lib/gcp_storage_emulator/settings.py -> build/bdist.linux-x86_64/wheel/./gcp_storage_emulator
copying build/lib/gcp_storage_emulator/storage.py -> build/bdist.linux-x86_64/wheel/./gcp_storage_emulator
running install_egg_info
running egg_info
writing src/gcp_storage_emulator.egg-info/PKG-INFO
writing dependency_links to src/gcp_storage_emulator.egg-info/dependency_links.txt
writing entry points to src/gcp_storage_emulator.egg-info/entry_points.txt
writing requirements to src/gcp_storage_emulator.egg-info/requires.txt
writing top-level names to src/gcp_storage_emulator.egg-info/top_level.txt
reading manifest file 'src/gcp_storage_emulator.egg-info/SOURCES.txt'
adding license file 'LICENCE.md'
writing manifest file 'src/gcp_storage_emulator.egg-info/SOURCES.txt'
Copying src/gcp_storage_emulator.egg-info to build/bdist.linux-x86_64/wheel/./gcp_storage_emulator-0.0.0.dev0-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/gcp_storage_emulator-0.0.0.dev0.dist-info/WHEEL
creating '/build/source/dist/.tmp-xq7u3m31/gcp_storage_emulator-0.0.0.dev0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'gcp_storage_emulator/__init__.py'
adding 'gcp_storage_emulator/__main__.py'
adding 'gcp_storage_emulator/exceptions.py'
adding 'gcp_storage_emulator/server.py'
adding 'gcp_storage_emulator/settings.py'
adding 'gcp_storage_emulator/storage.py'
adding 'gcp_storage_emulator/handlers/__init__.py'
adding 'gcp_storage_emulator/handlers/buckets.py'
adding 'gcp_storage_emulator/handlers/objects.py'
adding 'gcp_storage_emulator-0.0.0.dev0.dist-info/licenses/LICENCE.md'
adding 'gcp_storage_emulator-0.0.0.dev0.dist-info/METADATA'
adding 'gcp_storage_emulator-0.0.0.dev0.dist-info/WHEEL'
adding 'gcp_storage_emulator-0.0.0.dev0.dist-info/entry_points.txt'
adding 'gcp_storage_emulator-0.0.0.dev0.dist-info/top_level.txt'
adding 'gcp_storage_emulator-0.0.0.dev0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built gcp_storage_emulator-0.0.0.dev0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gcp_storage_emulator-0.0.0.dev0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed gcp_storage_emulator-0.0.0.dev0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/yd5gz4zacwc5z5i2v5vl2ba0lj0lyvw1-python3.12-gcp-storage-emulator-2024.08.03
checking for references to /build/ in /nix/store/yd5gz4zacwc5z5i2v5vl2ba0lj0lyvw1-python3.12-gcp-storage-emulator-2024.08.03...
patching script interpreter paths in /nix/store/yd5gz4zacwc5z5i2v5vl2ba0lj0lyvw1-python3.12-gcp-storage-emulator-2024.08.03
stripping (with command strip and flags -S -p) in  /nix/store/yd5gz4zacwc5z5i2v5vl2ba0lj0lyvw1-python3.12-gcp-storage-emulator-2024.08.03/lib /nix/store/yd5gz4zacwc5z5i2v5vl2ba0lj0lyvw1-python3.12-gcp-storage-emulator-2024.08.03/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/7nz067mik3xxj6335l0xw792gk11gyx4-python3.12-gcp-storage-emulator-2024.08.03-dist
checking for references to /build/ in /nix/store/7nz067mik3xxj6335l0xw792gk11gyx4-python3.12-gcp-storage-emulator-2024.08.03-dist...
patching script interpreter paths in /nix/store/7nz067mik3xxj6335l0xw792gk11gyx4-python3.12-gcp-storage-emulator-2024.08.03-dist
Rewriting #!/nix/store/mb8ppslyqw72l58hbhn97zx2v2zvczhr-python3-3.12.9/bin/python3.12 to #!/nix/store/mb8ppslyqw72l58hbhn97zx2v2zvczhr-python3-3.12.9
wrapping `/nix/store/yd5gz4zacwc5z5i2v5vl2ba0lj0lyvw1-python3.12-gcp-storage-emulator-2024.08.03/bin/gcp-storage-emulator'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: gcp_storage_emulator
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.12.9, pytest-8.3.5, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
testpaths: tests
plugins: cov-nixpkgs-stub-1.0.0
collected 95 items                                                             

tests/test_main.py ....                                                  [  4%]
tests/test_server.py ........................................F.......... [ 57%]
.................s........                                               [ 85%]
tests/test_storage.py ..............                                     [100%]

=================================== FAILURES ===================================
____________________ ObjectsTests.test_invalid_crc32c_hash _____________________

self = <tests.test_server.ObjectsTests testMethod=test_invalid_crc32c_hash>

    def test_invalid_crc32c_hash(self):
        content = b"Hello World"
        bucket = self._client.create_bucket("testbucket")
        blob = bucket.blob("hashtest")
        blob.crc32c = "deadbeef"
>       with self.assertRaises(BadRequest):
E       AssertionError: BadRequest not raised

tests/test_server.py:462: AssertionError
----------------------------- Captured stderr call -----------------------------
Starting new HTTP connection (1): localhost:9023
[BUCKETS] Received request to create bucket with name testbucket
"POST /storage/v1/b?project=%5BPROJECT%5D&prettyPrint=false HTTP/1.1" 200 -
http://localhost:9023 "POST /storage/v1/b?project=%5BPROJECT%5D&prettyPrint=false HTTP/1.1" 200 448
Resetting dropped connection: localhost
"POST /upload/storage/v1/b/testbucket/o?uploadType=multipart HTTP/1.1" 200 -
http://localhost:9023 "POST /upload/storage/v1/b/testbucket/o?uploadType=multipart HTTP/1.1" 200 667
------------------------------ Captured log call -------------------------------
DEBUG    urllib3.connectionpool:connectionpool.py:241 Starting new HTTP connection (1): localhost:9023
DEBUG    api.bucket:buckets.py:87 [BUCKETS] Received request to create bucket with name testbucket
INFO     gcp_storage_emulator.server:server.py:381 "POST /storage/v1/b?project=%5BPROJECT%5D&prettyPrint=false HTTP/1.1" 200 -
DEBUG    urllib3.connectionpool:connectionpool.py:544 http://localhost:9023 "POST /storage/v1/b?project=%5BPROJECT%5D&prettyPrint=false HTTP/1.1" 200 448
DEBUG    urllib3.connectionpool:connectionpool.py:289 Resetting dropped connection: localhost
INFO     gcp_storage_emulator.server:server.py:381 "POST /upload/storage/v1/b/testbucket/o?uploadType=multipart HTTP/1.1" 200 -
DEBUG    urllib3.connectionpool:connectionpool.py:544 http://localhost:9023 "POST /upload/storage/v1/b/testbucket/o?uploadType=multipart HTTP/1.1" 200 667
=============================== warnings summary ===============================
../../nix/store/m0v5n75mbac6z6nm6xi8yzyspcl29rp1-python3.12-fs-2.4.16/lib/python3.12/site-packages/fs/__init__.py:4
  /nix/store/m0v5n75mbac6z6nm6xi8yzyspcl29rp1-python3.12-fs-2.4.16/lib/python3.12/site-packages/fs/__init__.py:4: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
    __import__("pkg_resources").declare_namespace(__name__)  # type: ignore

../../nix/store/m0v5n75mbac6z6nm6xi8yzyspcl29rp1-python3.12-fs-2.4.16/lib/python3.12/site-packages/fs/__init__.py:4
  /nix/store/m0v5n75mbac6z6nm6xi8yzyspcl29rp1-python3.12-fs-2.4.16/lib/python3.12/site-packages/fs/__init__.py:4: DeprecationWarning: Deprecated call to `pkg_resources.declare_namespace('fs')`.
  Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resources.declare_namespace`. See https://setuptools.pypa.io/en/latest/references/keywords.html#keyword-namespace-packages
    __import__("pkg_resources").declare_namespace(__name__)  # type: ignore

../../nix/store/m0v5n75mbac6z6nm6xi8yzyspcl29rp1-python3.12-fs-2.4.16/lib/python3.12/site-packages/fs/opener/__init__.py:6
  /nix/store/m0v5n75mbac6z6nm6xi8yzyspcl29rp1-python3.12-fs-2.4.16/lib/python3.12/site-packages/fs/opener/__init__.py:6: DeprecationWarning: Deprecated call to `pkg_resources.declare_namespace('fs.opener')`.
  Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resources.declare_namespace`. See https://setuptools.pypa.io/en/latest/references/keywords.html#keyword-namespace-packages
    __import__("pkg_resources").declare_namespace(__name__)  # type: ignore

../../nix/store/d0wvb8k77xziy2zmlmp02wpdxxn51w11-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/pkg_resources/__init__.py:2559
  /nix/store/d0wvb8k77xziy2zmlmp02wpdxxn51w11-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/pkg_resources/__init__.py:2559: DeprecationWarning: Deprecated call to `pkg_resources.declare_namespace('fs')`.
  Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resources.declare_namespace`. See https://setuptools.pypa.io/en/latest/references/keywords.html#keyword-namespace-packages
    declare_namespace(parent)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_server.py::ObjectsTests::test_invalid_crc32c_hash - AssertionError: BadRequest not raised
============= 1 failed, 93 passed, 1 skipped, 4 warnings in 3.96s ==============
```
### Additional context

Note: this package is required for `open-webui` to build.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2-cachyos, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/wq80rglj41byc1bbzj3lfj7pgc3k738m-source`

### Notify maintainers

@drupol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399095
