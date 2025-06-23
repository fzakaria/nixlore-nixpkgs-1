From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rocmPackages.clr
Date: Mon, 23 Jun 2025 21:00:51 +0000
Message-ID: <419379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419379
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Add `rocmPackages.clr` to your hardware.graphics.extraPackages.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
clr> stripping (with command strip and flags -S -p) in  /nix/store/736k37bv12j1w9zwlsgv11z75v32x2hr-clr-6.3.3/lib /nix/store/736k37bv12j1w9zwlsgv11z75v32x2hr-clr-6.3.3/bin
clr> shrinking RPATHs of ELF executables and libraries in /nix/store/a4as8jqxmdr9ay76n88lgplbs2mw40ij-clr-6.3.3-icd
clr> checking for references to /build/ in /nix/store/a4as8jqxmdr9ay76n88lgplbs2mw40ij-clr-6.3.3-icd...
clr> patching script interpreter paths in /nix/store/a4as8jqxmdr9ay76n88lgplbs2mw40ij-clr-6.3.3-icd
error: output '/nix/store/a4as8jqxmdr9ay76n88lgplbs2mw40ij-clr-6.3.3-icd' is not allowed to refer to the following paths:
         /nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0
error: 1 dependencies of derivation '/nix/store/mi3ls9pbslw0d4brgnlj19y4zrzcg1dq-graphics-drivers.drv' failed to build
```

### Additional context

_No response_

### System metadata

❯  nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250615.6d34a17`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/90nmi98p647blfd8li50mmh47swavk15-source`

### Notify maintainers

CC @LunNova @rhendric @GZGavinZhao @lovesegfault 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419379
