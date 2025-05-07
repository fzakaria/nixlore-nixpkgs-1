From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskellPackages.system-fileio
Date: Wed, 07 May 2025 08:02:14 +0000
Message-ID: <404867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404867
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Due to #384127 `haskellPackages.system-fileio` fails to build due to test failures (see hydra build log)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/296325256

### Relevant log output

```console
Running 1 test suites...
Test suite filesystem_tests: RUNNING...
[ FAIL  ] posix.isFile.iso8859
  tests/FilesystemTests/Posix.hs:700
  boolean assertion failed

[ FAIL  ] posix.isFile.pipe.iso8859
  tests/FilesystemTests/Posix.hs:732
  boolean assertion failed

[ FAIL  ] posix.isDirectory.iso8859
  tests/FilesystemTests/Posix.hs:714
  boolean assertion failed

[ FAIL  ] posix.rename.iso8859
  tests/FilesystemTests/Posix.hs:700
  boolean assertion failed

[ FAIL  ] posix.canonicalizePath.iso8859
  tests/FilesystemTests/Posix.hs:724
  boolean assertion failed

[ ABORT ] posix.createDirectory.iso8859
  Test aborted due to exception: /private/tmp/nix-build-system-fileio-0.3.16.6.drv-0/tests.iso8859.-23325e02016b6bb6/¡¢£.d: createDirectory: invalid argument (Illegal byte sequence)

[ ABORT ] posix.createTree.iso8859
  Test aborted due to exception: /private/tmp/nix-build-system-fileio-0.3.16.6.drv-0/tests.iso8859.-bd243bf2773395e9/¡¢£.d/: createTree: invalid argument (Illegal byte sequence)

[ ABORT ] posix.createTree.iso8859-slash
  Test aborted due to exception: /private/tmp/nix-build-system-fileio-0.3.16.6.drv-0/tests.iso8859-slash.-300a08978875e30e/¡¢£.d/: createTree: invalid argument (Illegal byte sequence)

[ FAIL  ] posix.removeFile.iso8859
  tests/FilesystemTests/Posix.hs:700
  boolean assertion failed

[ FAIL  ] posix.removeDirectory.iso8859
  tests/FilesystemTests/Posix.hs:714
  boolean assertion failed

[ FAIL  ] posix.removeTree.iso8859
  tests/FilesystemTests/Posix.hs:714
  boolean assertion failed

[ FAIL  ] posix.getWorkingDirectory.iso8859
  tests/FilesystemTests/Posix.hs:714
  boolean assertion failed

[ FAIL  ] posix.setWorkingDirectory.iso8859
  tests/FilesystemTests/Posix.hs:714
  boolean assertion failed

[ FAIL  ] posix.getModified.iso8859
  tests/FilesystemTests/Posix.hs:700
  boolean assertion failed

[ FAIL  ] posix.getSize.iso8859
  tests/FilesystemTests/Posix.hs:700
  boolean assertion failed

FAIL: 81 tests run, 54 tests passed, 12 tests skipped, 12 tests failed, 3 tests aborted
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/726wijcw3bg395lr9c0mmz4w5pjs1ipq-source`

### Notify maintainers

@NixOS/haskell 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404867
