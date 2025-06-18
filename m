From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_6_1_hardened.dddvb.x86_64-linux
Date: Wed, 18 Jun 2025 20:00:46 +0000
Message-ID: <417942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417942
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

https://hydra.nixos.org/build/299245319

### Relevant log output
```console
modconfig.c: In function 'mci_lic':
modconfig.c:461:14: error: passing argument 1 of 'dump' from incompatible pointer type []
  461 |         dump(&res->license, sizeof(res->license));
      |              ^~~~~~~~~~~~~
      |              |
      |              struct <anonymous> *
modconfig.c:252:26: note: expected 'const uint8_t *' {aka 'const unsigned char *'} but argument is of type 'struct <anonymous> *'
  252 | void dump(const uint8_t *b, int l)
      |           ~~~~~~~~~~~~~~~^
```
### Additional context

Tracking: #388196

### System metadata

Hydra

### Notify maintainers

unmaintained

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417942
