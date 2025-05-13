From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.sourceHighlight
Date: Tue, 13 May 2025 04:59:12 +0000
Message-ID: <406659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406659
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build the package

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

N/A

### Relevant log output

```console
source-highlight> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_ldadd8_relax' in '/nix/store/zas2h7adawm7vq62qdg0205x9p16fw59-aarch64-unknown-linux-gnu-clang-wrapper-19.1.7/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_ldadd8_1.S.o)' is referenced by DSO '../lib/srchilite/.libs/libsource-highlight.so'
source-highlight> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_ldadd8_acq_rel' in '/nix/store/zas2h7adawm7vq62qdg0205x9p16fw59-aarch64-unknown-linux-gnu-clang-wrapper-19.1.7/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_ldadd8_4.S.o)' is referenced by DSO '../lib/srchilite/.libs/libsource-highlight.so'
source-highlight> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_cas8_acq_rel' in '/nix/store/zas2h7adawm7vq62qdg0205x9p16fw59-aarch64-unknown-linux-gnu-clang-wrapper-19.1.7/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_cas8_4.S.o)' is referenced by DSO '../lib/srchilite/.libs/libsource-highlight.so'
source-highlight> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_ldadd4_relax' in '/nix/store/zas2h7adawm7vq62qdg0205x9p16fw59-aarch64-unknown-linux-gnu-clang-wrapper-19.1.7/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_ldadd4_1.S.o)' is referenced by DSO '../lib/srchilite/.libs/libsource-highlight.so'
source-highlight> aarch64-unknown-linux-gnu-ld: error: non-exported symbol '__aarch64_ldadd4_acq_rel' in '/nix/store/zas2h7adawm7vq62qdg0205x9p16fw59-aarch64-unknown-linux-gnu-clang-wrapper-19.1.7/resource-root/lib/linux/libclang_rt.builtins-aarch64.a(outline_atomic_ldadd4_4.S.o)' is referenced by DSO '../lib/srchilite/.libs/libsource-highlight.so'
source-highlight> clang++: error: linker command failed with exit code 1 (use -v to see invocation)
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.05 (Warbler), 25.05.20250506.72ec443`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source`

### Notify maintainers

@SuperSandro2000 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/406659
