From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.icontract
Date: Sat, 08 Feb 2025 17:48:49 +0000
Message-ID: <380413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380413
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

build the `python312Packages.icontract`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/287769110

### Relevant log output
```console
error: builder for '/nix/store/whgw94y0l9msjqy3xxfqffypf1ghyyxq-python3.12-icontract-2.7.1.drv' failed with exit code 1;
       last 25 log lines:
       > creating build/bdist.linux-x86_64/wheel/icontract-2.7.1.dist-info/WHEEL
       > creating '/build/source/dist/.tmp-ak32rvs_/icontract-2.7.1-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
       > adding 'icontract/__init__.py'
       > adding 'icontract/_checkers.py'
       > adding 'icontract/_decorators.py'
       > adding 'icontract/_globals.py'
       > adding 'icontract/_metaclass.py'
       > adding 'icontract/_recompute.py'
       > adding 'icontract/_represent.py'
       > adding 'icontract/_types.py'
       > adding 'icontract/errors.py'
       > adding 'icontract/py.typed'
       > adding 'icontract-2.7.1.dist-info/LICENSE.txt'
       > adding 'icontract-2.7.1.dist-info/METADATA'
       > adding 'icontract-2.7.1.dist-info/WHEEL'
       > adding 'icontract-2.7.1.dist-info/top_level.txt'
       > adding 'icontract-2.7.1.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built icontract-2.7.1-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for icontract-2.7.1-py3-none-any.whl
       >   - asttokens<3,>=2 not satisfied by version 3.0.0
       For full logs, run 'nix log /nix/store/whgw94y0l9msjqy3xxfqffypf1ghyyxq-python3.12-icontract-2.7.1.drv'.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05.20250204.608729e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/nix/store/dkdxg0qxxljgpm0byfwk4yl6q2shjv97-source`

### Notify maintainers

@gador @thiagokokada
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380413
