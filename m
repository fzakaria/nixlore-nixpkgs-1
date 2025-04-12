From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: yosys on darwin
Date: Sat, 12 Apr 2025 11:38:33 +0000
Message-ID: <398121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398121
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build `yosys` on darwin.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

500 Internal Server Error

### Relevant log output
```console
ERROR: FF myDFFP.$auto$ff.cc:266:slice$814 (type $_DFF_PP1_) cannot be legalized: unsupported initial value and async reset value combination
Expected error pattern 'unsupported initial value and async reset value combination' found !!!
...
ERROR: Signal difference
Expected error pattern 'Signal difference' found !!!
...
make -C tests/sim -f run-test.mk
make[1]: Entering directory '/private/tmp/nix-build-yosys-0.51.drv-1/source/tests/sim'
dyld[64511]: Library not loaded: @rpath/libJudy.1.dylib
  Referenced from: <9DDACBAD-0218-3996-8431-48572F6EABDF> /nix/store/pglbyz3zdwigkcmjpdc15ff7d577372l-gtkwave-3.3.121/bin/.vcd2fst-wrapped
  Reason: tried: '/usr/local/lib/libJudy.1.dylib' (no such file), '/usr/lib/libJudy.1.dylib' (no such file, not in dyld cache)
ERROR: Shell command failed!
```
### Additional context

_No response_

### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/p85pszff5qj6gqybi0fcwf6yr2nvyiiq-source`
```
### Notify maintainers

cc @VShell @thoughtpolice @Luflosi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/398121
