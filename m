From: "ananthb" <ananthb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs 20.19.0
Date: Sat, 26 Apr 2025 17:21:42 +0000
Message-ID: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

I ran `nix flake update` and tried rebuilding with `nix run nix-darwin/nix-darwin-24.11#darwin-rebuild -- switch`. This command failed with an error from the `cctest` part of the Makefile. The error output says something about test failures.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building the system configuration...
warning: Git tree '/Users/ananth/src/machines' is dirty
error: builder for '/nix/store/m7gxzgk460q28z52xh211r0gwvz4ak24-nodejs-20.19.0.drv' failed with exit code 2;
       last 25 log lines:
       > [  FAILED  ] InspectorSocketTest.HostCheckedForGET
       > [  FAILED  ] InspectorSocketTest.HostCheckedForUPGRADE
       > [  FAILED  ] InspectorSocketTest.HostIPChecked
       > [  FAILED  ] InspectorSocketTest.HostNegativeIPChecked
       > [  FAILED  ] InspectorSocketTest.HostIpOctetOutOfIntRangeChecked
       > [  FAILED  ] InspectorSocketTest.HostIpOctetFarOutOfIntRangeChecked
       > [  FAILED  ] InspectorSocketTest.HostIpEmptyOctetStartChecked
       > [  FAILED  ] InspectorSocketTest.HostIpEmptyOctetMidChecked
       > [  FAILED  ] InspectorSocketTest.HostIpEmptyOctetEndChecked
       > [  FAILED  ] InspectorSocketTest.HostIpTooFewOctetsChecked
       > [  FAILED  ] InspectorSocketTest.HostIpTooManyOctetsChecked
       > [  FAILED  ] InspectorSocketTest.HostIpInvalidOctalOctetStartChecked
       > [  FAILED  ] InspectorSocketTest.HostIpInvalidOctalOctetMidChecked
       > [  FAILED  ] InspectorSocketTest.HostIpInvalidOctalOctetEndChecked
       > [  FAILED  ] InspectorSocketTest.HostIpLeadingZeroStartChecked
       > [  FAILED  ] InspectorSocketTest.HostIpLeadingZeroMidChecked
       > [  FAILED  ] InspectorSocketTest.HostIpLeadingZeroEndChecked
       > [  FAILED  ] InspectorSocketTest.HostIPNonRoutable
       > [  FAILED  ] InspectorSocketTest.HostIPv6NonRoutable
       > [  FAILED  ] InspectorSocketTest.HostIPv6NonRoutableDual
       > [  FAILED  ] InspectorSocketTest.HostIPv4InSquareBrackets
       > [  FAILED  ] InspectorSocketTest.HostIPv6InvalidAbbreviation
       >
       > 40 FAILED TESTS
       > make: *** [Makefile:295: cctest] Error 1
       For full logs, run 'nix log /nix/store/m7gxzgk460q28z52xh211r0gwvz4ak24-nodejs-20.19.0.drv'.
error: 1 dependencies of derivation '/nix/store/02siimk2x8lpjrwj6scwvfag9db1y2af-neovim-0.10.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ckyknc3wxyvcg37iiaalhf56qgr2nccf-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6lzrpwhkbah7cqifwhi4g0cz9c67v17d-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9whvyjs401ixyb4klbfin6bbxrf9l59h-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p5glnx5ngndx27qxjqlki8rxv4zrynxd-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pxpibqvkc67k819rzgx2r5j3jjfwg4qa-neovim-0.10.2-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qh1536k64i3f6rm3la2w1px3r14s8052-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6xmqa56cvs3iiqm6y2xxfsf2r5r5k2lm-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6rli5x72ksbidgdkg291vbfraxgzjrd6-activation-ananth.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402079
