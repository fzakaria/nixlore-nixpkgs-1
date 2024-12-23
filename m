From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.12-ansible-core-2.17.6 after staging-next 2024-12-04 #361878
Date: Mon, 23 Dec 2024 16:47:50 +0000
Message-ID: <367687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367687
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build python3.12-ansible-core at nixpkgs/master

## Build log
```
ERROR Missing dependencies:
        setuptools<=75.3.0,>=66.1.0
```
Build Log
```
error: builder for '/nix/store/7yi36vvdbigl7qzqgi4fg5ijp68sjcwk-python3.12-ansible-core-2.17.6.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: patchPhase
       > substituteStream() in derivation python3.12-ansible-core-2.17.6: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'lib/ansible/executor/task_executor.py')
       > patching script interpreter paths in packaging/cli-doc/build.py
       > packaging/cli-doc/build.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python"
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > running egg_info
       > writing lib/ansible_core.egg-info/PKG-INFO
       > writing dependency_links to lib/ansible_core.egg-info/dependency_links.txt
       > writing entry points to lib/ansible_core.egg-info/entry_points.txt
       > writing requirements to lib/ansible_core.egg-info/requires.txt
       > writing top-level names to lib/ansible_core.egg-info/top_level.txt
       > reading manifest file 'lib/ansible_core.egg-info/SOURCES.txt'
       > reading manifest template 'MANIFEST.in'
       > adding license file 'COPYING'
       > writing manifest file 'lib/ansible_core.egg-info/SOURCES.txt'
       >
       > ERROR Missing dependencies:
       >        setuptools<=75.3.0,>=66.1.0
       For full logs, run 'nix log /nix/store/7yi36vvdbigl7qzqgi4fg5ijp68sjcwk-python3.12-ansible-core-2.17.6.drv'.
```
## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367687
