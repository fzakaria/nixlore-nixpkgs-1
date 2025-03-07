From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode-extensions.ms-python.python
Date: Fri, 07 Mar 2025 08:43:18 +0000
Message-ID: <387823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387823
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix-build /nix/store/60x8kkwylx5bknbnyskb8fdl0dabpac4-vscode-extension-ms-python-python-2025.2.0.drv`

Nixpkgs Revision: 6313551cd05425cd5b3e63fe47dbc324eabb15e4

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/291909770

### Relevant log output

```console
Build log:

error: hash mismatch in fixed-output derivation '/nix/store/8jg8d3jrhjw142s96lhbfnljwx5h144c-ms-python-python.zip.drv':
         specified: sha256-bq6xcNTzGsnoAcwjn4yyCVN7n4kXOPULHu0V2Vgzu68=
            got:    sha256-f573A/7s8jVfH1f3ZYZSTftrfBs6iyMWewhorX4Z0Nc=
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.15-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250227.6313551`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/mipgp0fr3zlcihi4x7xb67v47yfxwcwh-source`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/387823
