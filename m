From: "Starnick4444" <Starnick4444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: quark-engine
Date: Thu, 13 Feb 2025 08:16:38 +0000
Message-ID: <381676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381676
X-GitHub-Login: Starnick4444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix build github:nixos/nixpkgs#quark-engine`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/289478625

### Relevant log output

```console
error: builder for '/nix/store/nka808vznvgm3kd9qbsr2iaa4a1yfrji-quark-engine-25.1.1.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'quark/utils/regex.py'
       > adding 'quark/utils/tools.py'
       > adding 'quark/utils/weight.py'
       > adding 'quark/webreport/__init__.py'
       > adding 'quark/webreport/analysis_report_layout.html'
       > adding 'quark/webreport/generate.py'
       > adding 'quark/webreport/genrule_report_layout.html'
       > adding 'quark_engine-25.1.1.dist-info/LICENSE'
       > adding 'quark_engine-25.1.1.dist-info/METADATA'
       > adding 'quark_engine-25.1.1.dist-info/WHEEL'
       > adding 'quark_engine-25.1.1.dist-info/entry_points.txt'
       > adding 'quark_engine-25.1.1.dist-info/top_level.txt'
       > adding 'quark_engine-25.1.1.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built quark_engine-25.1.1-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/quark_engine-25.1.1...OK
       > Repacking wheel as ./quark_engine-25.1.1-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for quark_engine-25.1.1-py3-none-any.whl
       >   - androguard==3.4.0a1 not satisfied by version 4.1.2
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250127.88a55df`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/381676
