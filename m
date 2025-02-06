From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.python-on-whales @ 0.75.1
Date: Thu, 06 Feb 2025 20:57:09 +0000
Message-ID: <379906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379906
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Discovered during a `nixpkgs-review` of an update to `python312Packages.langchain`
```sh
       > Successfully built python_on_whales-0.75.1-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for python_on_whales-0.75.1-py3-none-any.whl
       >   - pydantic!=2.0.*,<3,>=2 not satisfied by version 1.10.16
       For full logs, run 'nix log /nix/store/6wyzpr5w2ijgc1q3bbxj4jpwdsxbakvi-python3.12-python-on-whales-0.75.1.drv'.
```
Which then caused multiple other package to not build.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
> Successfully built python_on_whales-0.75.1-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for python_on_whales-0.75.1-py3-none-any.whl
       >   - pydantic!=2.0.*,<3,>=2 not satisfied by version 1.10.16
       For full logs, run 'nix log /nix/store/6wyzpr5w2ijgc1q3bbxj4jpwdsxbakvi-python3.12-python-on-whales-0.75.1.drv'.
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.11, NixOS, 25.05 (Warbler), 25.05.20250201.3a22805`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.12`
- channels(root): `"nixos-23.05"`
- channels(sec): `""`
- nixpkgs: `/nix/store/hjb1rqv2mfs5ny47amj2gsc8xk05x5g6-source`

### Notify maintainers

@bcdarwin

**Note** PR to fix this in progress.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/379906
