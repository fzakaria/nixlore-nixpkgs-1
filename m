From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.pandoc-latex-environment
Date: Wed, 19 Mar 2025 08:13:55 +0000
Message-ID: <391224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391224
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Just try to build the package through e.g. `nix-shell -p python3Packages.pandoc-latex-environment`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
❯ nix-shell -p python3Packages.pandoc-latex-environment
this derivation will be built:
  /nix/store/1skih7bgqr2mdh703ld3rf2wnrlyw57h-python3.12-pandoc-latex-environment-1.2.0.0.drv
these 14 paths will be fetched (1.55 MiB download, 9.76 MiB unpacked):
  /nix/store/p5gffcz8s5cqw8fblvsbr5fnxdwl1gmf-pypa-build-hook.sh
  /nix/store/c4812j2xbmbw8db3srangg67cik3fvxv-pytest-check-hook
  /nix/store/pw1ryrc028p96sq22jpwx2a74kqpcdzd-python-runtime-deps-check-hook.sh
  /nix/store/9gpmzvvwqdxrjrpgzgi6qpasckbypxyl-python3.12-build-1.2.2.post1
  /nix/store/g94h18h550533zw4wfygkwdvmxigqmqn-python3.12-dunamai-1.23.0
  /nix/store/jshbgvylwl0ibxb7833gyy6qjr18sz34-python3.12-iniconfig-2.0.0
  /nix/store/h5mh5cws08a36svgdq4w00ma9s3nyb3k-python3.12-panflute-2.3.1
  /nix/store/cbh7i328l0bd7yzszpn5j43sfc5q165l-python3.12-pluggy-1.5.0
  /nix/store/w7vzs90i31gd4kg5vm2lx27yx8r24bjg-python3.12-poetry-core-2.0.1
  /nix/store/6wfa1y14yksinny3cy9di1j0hp40jfz6-python3.12-poetry-dynamic-versioning-1.7.0
  /nix/store/qjlm02ygx17jkx65bn7p51n2wif657vi-python3.12-pyproject-hooks-1.2.0
  /nix/store/vl9d79x9b9qyrihimavaaz8g5yla16d2-python3.12-pytest-8.3.4
  /nix/store/hf0f262a4r4vwx099vv6hn1kpiww8ad0-python3.12-tomlkit-0.13.2
  /nix/store/rc4rjbykqigc4i93yln4g6qgfv6sa5qk-source
copying path '/nix/store/rc4rjbykqigc4i93yln4g6qgfv6sa5qk-source' from 'https://cache.nixos.org'...
copying path '/nix/store/pw1ryrc028p96sq22jpwx2a74kqpcdzd-python-runtime-deps-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/h5mh5cws08a36svgdq4w00ma9s3nyb3k-python3.12-panflute-2.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/w7vzs90i31gd4kg5vm2lx27yx8r24bjg-python3.12-poetry-core-2.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/g94h18h550533zw4wfygkwdvmxigqmqn-python3.12-dunamai-1.23.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hf0f262a4r4vwx099vv6hn1kpiww8ad0-python3.12-tomlkit-0.13.2' from 'https://cache.nixos.org'...
copying path '/nix/store/jshbgvylwl0ibxb7833gyy6qjr18sz34-python3.12-iniconfig-2.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cbh7i328l0bd7yzszpn5j43sfc5q165l-python3.12-pluggy-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qjlm02ygx17jkx65bn7p51n2wif657vi-python3.12-pyproject-hooks-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9gpmzvvwqdxrjrpgzgi6qpasckbypxyl-python3.12-build-1.2.2.post1' from 'https://cache.nixos.org'...
copying path '/nix/store/vl9d79x9b9qyrihimavaaz8g5yla16d2-python3.12-pytest-8.3.4' from 'https://cache.nixos.org'...
copying path '/nix/store/p5gffcz8s5cqw8fblvsbr5fnxdwl1gmf-pypa-build-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/6wfa1y14yksinny3cy9di1j0hp40jfz6-python3.12-poetry-dynamic-versioning-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c4812j2xbmbw8db3srangg67cik3fvxv-pytest-check-hook' from 'https://cache.nixos.org'...
building '/nix/store/1skih7bgqr2mdh703ld3rf2wnrlyw57h-python3.12-pandoc-latex-environment-1.2.0.0.drv'...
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
unpacking source archive /nix/store/rc4rjbykqigc4i93yln4g6qgfv6sa5qk-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/whitelist.txt"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 1.2.0.0
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/qjlm02ygx17jkx65bn7p51n2wif657vi-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import 'hatchling.build'

ERROR Backend 'hatchling.build' is not available.
error: builder for '/nix/store/1skih7bgqr2mdh703ld3rf2wnrlyw57h-python3.12-pandoc-latex-environment-1.2.0.0.drv' failed with exit code 1;
       last 25 log lines:
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/rc4rjbykqigc4i93yln4g6qgfv6sa5qk-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/whitelist.txt"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 1.2.0.0
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       >
       > Traceback (most recent call last):
       >   File "/nix/store/qjlm02ygx17jkx65bn7p51n2wif657vi-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
       >     raise BackendUnavailable(
       > pyproject_hooks._impl.BackendUnavailable: Cannot import 'hatchling.build'
       >
       > ERROR Backend 'hatchling.build' is not available.
       For full logs, run 'nix log /nix/store/1skih7bgqr2mdh703ld3rf2wnrlyw57h-python3.12-pandoc-latex-environment-1.2.0.0.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4, NixOS, 25.05 (Warbler), 25.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/nix/store/593xvgv994xlkm5mb7w4p1xxnzrs9wv6-source`

### Notify maintainers

@Sigmanificient 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391224
