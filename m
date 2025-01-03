From: "danieru-desu" <danieru-desu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ansible-compat
Date: Fri, 03 Jan 2025 06:44:14 +0000
Message-ID: <370517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370517
X-GitHub-Login: danieru-desu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix build nixpkgs#python312Packages.ansible-compat` (i initially tried to build it as a dependency of ansible-lint in my nixos config, but it the error is the same anyway, and this is easier to do)

## Build log

Build Log
```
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
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sl0hypbdfn39hc0y02y8198r4z3viih2-ansible_compat-24.9.1.tar.gz
source root is ansible_compat-24.9.1
setting SOURCE_DATE_EPOCH to timestamp 1726676758 of file ansible_compat-24.9.1/setup.cfg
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
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 24.9.1
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
writing src/ansible_compat.egg-info/PKG-INFO
writing dependency_links to src/ansible_compat.egg-info/dependency_links.txt
writing requirements to src/ansible_compat.egg-info/requires.txt
writing top-level names to src/ansible_compat.egg-info/top_level.txt
reading manifest file 'src/ansible_compat.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'src/ansible_compat.egg-info/SOURCES.txt'
* Building wheel...
running bdist_wheel
running build
running build_py
creating build/lib/ansible_compat
copying src/ansible_compat/_version.py -> build/lib/ansible_compat
copying src/ansible_compat/runtime.py -> build/lib/ansible_compat
copying src/ansible_compat/constants.py -> build/lib/ansible_compat
copying src/ansible_compat/__init__.py -> build/lib/ansible_compat
copying src/ansible_compat/errors.py -> build/lib/ansible_compat
copying src/ansible_compat/loaders.py -> build/lib/ansible_compat
copying src/ansible_compat/prerun.py -> build/lib/ansible_compat
copying src/ansible_compat/types.py -> build/lib/ansible_compat
copying src/ansible_compat/schema.py -> build/lib/ansible_compat
copying src/ansible_compat/ports.py -> build/lib/ansible_compat
copying src/ansible_compat/config.py -> build/lib/ansible_compat
running egg_info
writing src/ansible_compat.egg-info/PKG-INFO
writing dependency_links to src/ansible_compat.egg-info/dependency_links.txt
writing requirements to src/ansible_compat.egg-info/requires.txt
writing top-level names to src/ansible_compat.egg-info/top_level.txt
reading manifest file 'src/ansible_compat.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'src/ansible_compat.egg-info/SOURCES.txt'
copying src/ansible_compat/py.typed -> build/lib/ansible_compat
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/ansible_compat
copying build/lib/ansible_compat/config.py -> build/bdist.linux-x86_64/wheel/./ansible_compat
copying build/lib/ansible_compat/loaders.py -> build/bdist.linux-x86_64/wheel/./ansible_compat
copying build/lib/ansible_compat/schema.py -> build/bdist.linux-x86_64/wheel/./ansible_compat
copying build/lib/ansible_compat/py.typed -> build/bdist.linux-x86_64/wheel/./ansible_compat
copying build/lib/ansible_compat/prerun.py -> build/bdist.linux-x86_64/wheel/./ansible_compat
copying build/lib/ansible_compat/errors.py -> build/bdist.linux-x86_64/wheel/./ansible_compat
copying build/lib/ansible_compat/types.py -> build/bdist.linux-x86_64/wheel/./ansible_compat
copying build/lib/ansible_compat/_version.py -> build/bdist.linux-x86_64/wheel/./ansible_compat
copying build/lib/ansible_compat/ports.py -> build/bdist.linux-x86_64/wheel/./ansible_compat
copying build/lib/ansible_compat/runtime.py -> build/bdist.linux-x86_64/wheel/./ansible_compat
copying build/lib/ansible_compat/constants.py -> build/bdist.linux-x86_64/wheel/./ansible_compat
copying build/lib/ansible_compat/__init__.py -> build/bdist.linux-x86_64/wheel/./ansible_compat
running install_egg_info
Copying src/ansible_compat.egg-info to build/bdist.linux-x86_64/wheel/./ansible_compat-24.9.1-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/ansible_compat-24.9.1.dist-info/WHEEL
creating '/build/ansible_compat-24.9.1/dist/.tmp-0z0fx8vb/ansible_compat-24.9.1-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'ansible_compat/__init__.py'
adding 'ansible_compat/_version.py'
adding 'ansible_compat/config.py'
adding 'ansible_compat/constants.py'
adding 'ansible_compat/errors.py'
adding 'ansible_compat/loaders.py'
adding 'ansible_compat/ports.py'
adding 'ansible_compat/prerun.py'
adding 'ansible_compat/py.typed'
adding 'ansible_compat/runtime.py'
adding 'ansible_compat/schema.py'
adding 'ansible_compat/types.py'
adding 'ansible_compat-24.9.1.dist-info/LICENSE'
adding 'ansible_compat-24.9.1.dist-info/METADATA'
adding 'ansible_compat-24.9.1.dist-info/WHEEL'
adding 'ansible_compat-24.9.1.dist-info/top_level.txt'
adding 'ansible_compat-24.9.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built ansible_compat-24.9.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ansible_compat-24.9.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed ansible_compat-24.9.1-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/wbjd5vb5ia14rjx8phwaii7pyidrvw84-python3.12-ansible-compat-24.9.1
checking for references to /build/ in /nix/store/wbjd5vb5ia14rjx8phwaii7pyidrvw84-python3.12-ansible-compat-24.9.1...
patching script interpreter paths in /nix/store/wbjd5vb5ia14rjx8phwaii7pyidrvw84-python3.12-ansible-compat-24.9.1
stripping (with command strip and flags -S -p) in  /nix/store/wbjd5vb5ia14rjx8phwaii7pyidrvw84-python3.12-ansible-compat-24.9.1/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/54djpihia1c2k96719igrk6gxqi8yfc0-python3.12-ansible-compat-24.9.1-dist
checking for references to /build/ in /nix/store/54djpihia1c2k96719igrk6gxqi8yfc0-python3.12-ansible-compat-24.9.1-dist...
patching script interpreter paths in /nix/store/54djpihia1c2k96719igrk6gxqi8yfc0-python3.12-ansible-compat-24.9.1-dist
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
Check whether the following modules can be imported: ansible_compat
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.12.8, pytest-8.3.3, pluggy-1.5.0
rootdir: /build/ansible_compat-24.9.1
configfile: pyproject.toml
testpaths: test
plugins: flaky-3.8.1, mock-3.14.0
collecting ... 
collected 108 items / 24 deselected / 84 selected                              

test/test_api.py .                                                       [  1%]
test/test_config.py F.........                                           [ 13%]
test/test_configuration_example.py .                                     [ 14%]
test/test_loaders.py .                                                   [ 15%]
test/test_prerun.py .                                                    [ 16%]
test/test_runtime.py ................................................... [ 77%]
.............                                                            [ 92%]
test/test_runtime_example.py .                                           [ 94%]
test/test_schema.py ...                                                  [ 97%]
test/test_types.py .                                                     [ 98%]
test/test_version.py .                                                   [100%]

=================================== FAILURES ===================================
_________________________________ test_config __________________________________

    def test_config() -> None:
        """Checks that config vars are loaded with their expected type."""
        config = AnsibleConfig()
        assert isinstance(config.ACTION_WARNINGS, bool)
        assert isinstance(config.CACHE_PLUGIN_PREFIX, str)
        assert isinstance(config.CONNECTION_FACTS_MODULES, dict)
        assert config.ANSIBLE_COW_PATH is None
        assert isinstance(config.NETWORK_GROUP_MODULES, list)
>       assert isinstance(config.DEFAULT_GATHER_TIMEOUT, (int, type(None)))

test/test_config.py:27: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = {'ACTION_WARNINGS': True, 'AGNOSTIC_BECOME_PROMPT': True, 'ANSIBLE_CONNECTION_PATH': None, 'ANSIBLE_COW_ACCEPTLIST': [...KER_SHUTDOWN_POLL_COUNT': 0, 'WORKER_SHUTDOWN_POLL_DELAY': 0.1, 'YAML_FILENAME_EXTENSIONS': ['.yml', '.yaml', '.json']}
attr_name = 'DEFAULT_GATHER_TIMEOUT'

    def __getattribute__(self, attr_name: str) -> object:
        """Allow access of config options as attributes."""
        _dict = super().__dict__  # pylint: disable=no-member
        if attr_name in _dict:
            return _dict[attr_name]
    
        data = super().__getattribute__("data")
        if attr_name == "data":  # pragma: no cover
            return data
    
        name = attr_name.upper()
        if name in data:
            return data[name]
        if name in AnsibleConfig._aliases:
            return data[AnsibleConfig._aliases[name]]
    
>       return super().__getattribute__(attr_name)
E       AttributeError: 'AnsibleConfig' object has no attribute 'DEFAULT_GATHER_TIMEOUT'

/nix/store/wbjd5vb5ia14rjx8phwaii7pyidrvw84-python3.12-ansible-compat-24.9.1/lib/python3.12/site-packages/ansible_compat/config.py:463: AttributeError
=========================== short test summary info ============================
FAILED test/test_config.py::test_config - AttributeError: 'AnsibleConfig' object has no attribute 'DEFAULT_GATHER_TIM...
================= 1 failed, 83 passed, 24 deselected in 33.94s =================

```
## Additional context

the nixpkgs rev i used in my config initially which errors out is `88195a94f390381c6afcdaa933c2f6ff93959cb4`. on rev `9f918d616c5321ad374ae6cb5ea89c9e04bf3e58` it seems to building just fine

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 25.05 (Warbler), 25.05.20241229.88195a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8vz84mqgnm1gz5yk7hgnnb5gir5hjxas-source`

## Notify maintainers

@sengaya

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370517
