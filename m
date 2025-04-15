From: "christoph-blessing" <christoph-blessing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nitrokey-app2
Date: Tue, 15 Apr 2025 15:51:45 +0000
Message-ID: <398897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398897
X-GitHub-Login: christoph-blessing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

* Add nitrokey-app2 to system packages
* Rebuild system

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/294595543

### Relevant log output
```console
error: builder for '/nix/store/vfvindk4sz0nw5yg19a0ympmnfwdbx21-nitrokey-app2-2.3.3.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/gl1zpvp9m42h0dbzz7z5m6b66w0rz22j-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/pyproject.toml"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built nitrokeyapp-2.3.3-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/nitrokeyapp-2.3.3...OK
       > Repacking wheel as ./nitrokeyapp-2.3.3-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for nitrokeyapp-2.3.3-py3-none-any.whl
       >   - nitrokey<0.3.0,>=0.2.3 not satisfied by version 0.3.1
       For full logs, run 'nix log /nix/store/vfvindk4sz0nw5yg19a0ympmnfwdbx21-nitrokey-app2-2.3.3.drv'.
error: 1 dependencies of derivation '/nix/store/qlb5v7kkd0n1nfmgfln8ri4lpgia22f9-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1scq18csf75qm1izlnly8ps0spvpwiq1-nixos-system-nixe-work-25.05.20250412.2631b0b.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250322.1e5b653`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/fnc4632ncr5k5la19gp2gb255dx8pi9x-source`

### Notify maintainers

@999eagle @panicgh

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
GitHub: https://github.com/NixOS/nixpkgs/issues/398897
