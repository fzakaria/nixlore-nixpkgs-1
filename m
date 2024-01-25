From: "dcolestock" <dcolestock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.aocd
Date: Thu, 25 Jan 2024 18:05:45 +0000
Message-ID: <283807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283807
X-GitHub-Login: dcolestock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix build nixpkgs/612f97239e2cc474c13c9dafa0df378058c5ad8d#python311Packages.aocd

### Build log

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
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/wcpg052z7fahl2nsflmf7cj2w8fzkrwn-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_utils.py
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
[1m* Getting build dependencies for wheel...[0m
running egg_info
creating advent_of_code_data.egg-info
writing advent_of_code_data.egg-info/PKG-INFO
writing dependency_links to advent_of_code_data.egg-info/dependency_links.txt
writing entry points to advent_of_code_data.egg-info/entry_points.txt
writing requirements to advent_of_code_data.egg-info/requires.txt
writing top-level names to advent_of_code_data.egg-info/top_level.txt
writing manifest file 'advent_of_code_data.egg-info/SOURCES.txt'
reading manifest file 'advent_of_code_data.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'advent_of_code_data.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/aocd
copying aocd/utils.py -> build/lib/aocd
copying aocd/get.py -> build/lib/aocd
copying aocd/post.py -> build/lib/aocd
copying aocd/_ipykernel.py -> build/lib/aocd
copying aocd/__init__.py -> build/lib/aocd
copying aocd/runner.py -> build/lib/aocd
copying aocd/exceptions.py -> build/lib/aocd
copying aocd/models.py -> build/lib/aocd
copying aocd/cli.py -> build/lib/aocd
copying aocd/examples.py -> build/lib/aocd
copying aocd/cookies.py -> build/lib/aocd
running egg_info
writing advent_of_code_data.egg-info/PKG-INFO
writing dependency_links to advent_of_code_data.egg-info/dependency_links.txt
writing entry points to advent_of_code_data.egg-info/entry_points.txt
writing requirements to advent_of_code_data.egg-info/requires.txt
writing top-level names to advent_of_code_data.egg-info/top_level.txt
reading manifest file 'advent_of_code_data.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'advent_of_code_data.egg-info/SOURCES.txt'
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/aocd
copying build/lib/aocd/utils.py -> build/bdist.linux-x86_64/wheel/aocd
copying build/lib/aocd/get.py -> build/bdist.linux-x86_64/wheel/aocd
copying build/lib/aocd/post.py -> build/bdist.linux-x86_64/wheel/aocd
copying build/lib/aocd/_ipykernel.py -> build/bdist.linux-x86_64/wheel/aocd
copying build/lib/aocd/__init__.py -> build/bdist.linux-x86_64/wheel/aocd
copying build/lib/aocd/runner.py -> build/bdist.linux-x86_64/wheel/aocd
copying build/lib/aocd/exceptions.py -> build/bdist.linux-x86_64/wheel/aocd
copying build/lib/aocd/models.py -> build/bdist.linux-x86_64/wheel/aocd
copying build/lib/aocd/cli.py -> build/bdist.linux-x86_64/wheel/aocd
copying build/lib/aocd/examples.py -> build/bdist.linux-x86_64/wheel/aocd
copying build/lib/aocd/cookies.py -> build/bdist.linux-x86_64/wheel/aocd
running install_egg_info
Copying advent_of_code_data.egg-info to build/bdist.linux-x86_64/wheel/advent_of_code_data-2.0.1-py3.11.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/advent_of_code_data-2.0.1.dist-info/WHEEL
creating '/build/source/dist/.tmp-w73bycvt/advent_of_code_data-2.0.1-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'aocd/__init__.py'
adding 'aocd/_ipykernel.py'
adding 'aocd/cli.py'
adding 'aocd/cookies.py'
adding 'aocd/examples.py'
adding 'aocd/exceptions.py'
adding 'aocd/get.py'
adding 'aocd/models.py'
adding 'aocd/post.py'
adding 'aocd/runner.py'
adding 'aocd/utils.py'
adding 'advent_of_code_data-2.0.1.dist-info/LICENSE'
adding 'advent_of_code_data-2.0.1.dist-info/METADATA'
adding 'advent_of_code_data-2.0.1.dist-info/WHEEL'
adding 'advent_of_code_data-2.0.1.dist-info/entry_points.txt'
adding 'advent_of_code_data-2.0.1.dist-info/top_level.txt'
adding 'advent_of_code_data-2.0.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4madvent_of_code_data-2.0.1-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for advent_of_code_data-2.0.1-py3-none-any.whl
  - aocd-example-parser not installed
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@aadibajpai 


### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/gd9mmij8iifhldkhjsgbr08i55nm4lsg-nix-info
copying path '/nix/store/gd9mmij8iifhldkhjsgbr08i55nm4lsg-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(dan): `""`
 - channels(root): `"home-manager, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283807
