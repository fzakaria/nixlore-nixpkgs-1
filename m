From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: atf
Date: Wed, 04 Jun 2025 13:37:53 +0000
Message-ID: <413910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413910
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Just try to build statically atf: `nix-build -p pkgsStatic.atf`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/g4xv9015ka33hm8bhairra78qrxrh9q7-atf-static-aarch64-apple-darwin-0.23.drv' failed with exit code 1;
       last 25 log lines:
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wall... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wcast-qual... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wextra... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wpointer-arith... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wredundant-decls... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wreturn-type... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wshadow... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wsign-compare... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wswitch... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wwrite-strings... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -DNDEBUG... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wabi... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wctor-dtor-privacy... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wno-deprecated... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wno-non-template-friend... no
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wno-pmf-conversions... no
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wnon-virtual-dtor... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Woverloaded-virtual... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wreorder... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wsign-promo... yes
       > checking whether aarch64-apple-darwin-clang++ -std=c++14 supports -Wsynth... yes
       > checking whether vsnprintf is in std... no
       > checking whether getopt allows a + sign for POSIX behavior... configure: error: in '/private/tmp/nix-build-atf-static-aarch64-apple-darwin-0.23.drv-0/source':
       > configure: error: cannot run test program while cross compiling
```

### Additional context

Original job failure: https://github.com/pimalaya/ortie/actions/runs/15443361382/job/43466392315
Nix package used (outside of nixpkgs for now): https://github.com/pimalaya/ortie/blob/master/package.nix

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.22.1`
 - nixpkgs: `/nix/store/dzwwydggypqg4p8r6if5zdaqyzhsxjkd-source`

### Notify maintainers

@reckenrode 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413910
