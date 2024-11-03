From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: stdenv on armv7l-linux (bootstrap tarball outdated ?)
Date: Sun, 03 Nov 2024 14:33:34 +0000
Message-ID: <353403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353403
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```
$  nix-build --quiet -A stdenv --system armv7l-linux
Detected Bash version that isn't supported by Nixpkgs (4.4.23(1)-release)
Please install Bash 5 or greater to continue.
error: builder for '/nix/store/gchlc8ncmdybf3anl4aq3mmainyd147z-bootstrap-stage0-glibc-bootstrapFiles.drv' failed with exit code 1;
       last 2 log lines:
       > Detected Bash version that isn't supported by Nixpkgs (4.4.23(1)-release)
       > Please install Bash 5 or greater to continue.
       For full logs, run 'nix-store -l /nix/store/gchlc8ncmdybf3anl4aq3mmainyd147z-bootstrap-stage0-glibc-bootstrapFiles.drv'.
error: 1 dependencies of derivation '/nix/store/qccnzkxx60a6hlapnpsxjrqh2irxsbv2-bootstrap-stage-xgcc-gcc-wrapper-.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b3qjv2sl6g97x5isa2b3dw0pgvzhh64h-bootstrap-stage0-glibc-iconv-bootstrapFiles.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1yr92pzrwggk2zw16xsi1yhr98n92wck-bootstrap-stage1-gcc-wrapper-.drv' failed to build
error: 1 dependencies of derivation '/nix/store/klcc52ppkc1yr5ffd5ycfapdf27hxdnd-bootstrap-stage2-gcc-wrapper-13.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k0xjmbr95pjhydl0190wsdgy6mhpid4g-glibc-2.40-36.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mss7aqbn6hmk3xpnihfr802a3g9r8hpy-perl-5.40.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m8cr4d1zq2c7ksanjxiqc2c88y5w4c59-xgcc-13.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xqpmb1jxwprmiw7hcg1v907gh2clg6ss-stdenv-linux.drv' failed to build
```
### Additional context

probably the bootstrap tarball should be updated

### Notify maintainers

### Metadata

reproduced on current master 4ae2e647537bcdbb82265469442713d066675275

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353403
