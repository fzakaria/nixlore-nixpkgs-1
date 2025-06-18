From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_5_15_hardened.rtl8852bu
Date: Wed, 18 Jun 2025 19:56:02 +0000
Message-ID: <417940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417940
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Hydra

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/299243426

### Relevant log output
```console
/build/source/phl/phl_cmd_ps.c:2395:44: error: positional initialization of field in 'struct' declared with 'designated_init' attribute []
 2395 |         struct phl_bk_module_ops bk_ops = {0};
      |                                            ^
/build/source/phl/phl_cmd_ps.c:2395:44: note: (near initialization for 'bk_ops')
/build/source/phl/phl_cmd_ps.c:2395:44: error: invalid initializer
/build/source/phl/phl_cmd_ps.c:2395:44: note: (near initialization for 'bk_ops.<anonymous>')
```
### Additional context

_No response_

### System metadata

Hydra

### Notify maintainers

@lonyelon @thtrf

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417940
