From: "madsamjp" <madsamjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_6_13.acpi_call.aarch64-linux
Date: Tue, 21 Jan 2025 21:10:26 +0000
Message-ID: <375641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375641
X-GitHub-Login: madsamjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

I'm not sure how to reproduce this issue as it's part of my nixos configuration. However I believe it's linked to this issue: https://github.com/NixOS/nixpkgs/issues/375605.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/286311372#tabs-summary

### Relevant log output

```console
error: builder for '/nix/store/h1ddz8r4qhgg5sxjnprj0bkvw6k00pyv-acpi-call-1.2.2-6.13.drv' failed with exit code 2;
       last 25 log lines:
       > mkdir: cannot create directory '.tmp_78': Permission denied
       > mkdir: cannot create directory '.tmp_81': Permission denied
       > mkdir: cannot create directory '.tmp_84': Permission denied
       > mkdir: cannot create directory '.tmp_87': Permission denied
       > mkdir: cannot create directory '.tmp_90': Permission denied
       > mkdir: cannot create directory '.tmp_93': Permission denied
       > mkdir: cannot create directory '.tmp_96': Permission denied
       > mkdir: cannot create directory '.tmp_99': Permission denied
       > mkdir: cannot create directory '.tmp_102': Permission denied
       > mkdir: cannot create directory '.tmp_105': Permission denied
       > mkdir: cannot create directory '.tmp_108': Permission denied
       > mkdir: cannot create directory '.tmp_111': Permission denied
       > mkdir: cannot create directory '.tmp_114': Permission denied
       > mkdir: cannot create directory '.tmp_117': Permission denied
       > mkdir: cannot create directory '.tmp_120': Permission denied
       > mkdir: cannot create directory '.tmp_123': Permission denied
       > mkdir: cannot create directory '.tmp_126': Permission denied
       > mkdir: cannot create directory '.tmp_129': Permission denied
       > mkdir: cannot create directory '.tmp_132': Permission denied
       > mkdir: cannot create directory '.tmp_135': Permission denied
       > mkdir: cannot create directory '.tmp_138': Permission denied
       > /nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:777: /nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/include/config/auto.conf: No such file or directory
       > make[1]: *** [/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/build'
       > make: *** [Makefile:8: default] Error 2
       For full logs, run 'nix log /nix/store/h1ddz8r4qhgg5sxjnprj0bkvw6k00pyv-acpi-call-1.2.2-6.13.drv'.
error: 1 dependencies of derivation '/nix/store/3imhb1jbwzb3fy5mysm7pp2a86s9wxmx-linux-6.13-modules.drv' failed to build
error (ignored): error: cannot unlink '"/tmp/nix-build-nerdfonts-3.2.1.drv-0/build"': Directory not empty
error: 1 dependencies of derivation '/nix/store/qrlk0i7pjdav8fr5igbjw9jas1l648bj-nixos-system-citadel-24.11.20250121.62e8f9b.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 24.11 (Vicuna), 24.11.20250119.eacdab3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/kxwigpk0zg57l8bimy51m0m7mwm2c8j5-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/375641
