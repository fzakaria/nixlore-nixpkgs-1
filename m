From: "permezel" <permezel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trezor-suite: fails to build
Date: Thu, 16 Jan 2025 01:51:46 +0000
Message-ID: <374187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374187
X-GitHub-Login: permezel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Fails to build AppImage derivation, due to SHA512 hash mismatch.


### Steps to reproduce

```
%  nix-channel --list-generations
   1   2025-01-01 17:12:52
   2   2025-01-02 15:32:18
   3   2025-01-16 11:45:30   (current)
%  nix profile install nixpkgs#trezor-suite --impure
error: hash mismatch in fixed-output derivation '/nix/store/cdapb1g18qydkcr4r0w2mqf82q6fpmkm-Trezor-Suite-24.12.3-linux-arm64.AppImage.drv':
         specified: sha512-erNWQTaj/WWoqy3TO7wb+ijQkwXjqfCjqvQN6/9gCVjbHswURWHX36P0rJg9vuQu6odi5EKtooDusIxjIUkQzA==
            got:    sha512-kVyRtTJepCT0tFxCpLBNZ168h8IJCUhmQiw/PhvabPshwLzDSKK97F9jLnyXrW7mSS6TNjjNCoUyxwie1RDHew==
error: 1 dependencies of derivation '/nix/store/4wlrqvha9pv46w4f2q1gg33ibpd6glds-trezor-suite-24.12.3-extracted.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hj1xgkc66h0f61d0q5y0vx7g6s7fdxkg-trezor-suite-24.12.3.drv' failed to build
```

### Expected behaviour

I expect it to succeed.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.4-asahi, NixOS, 25.05 (Warbler), 25.05beta738172.eb62e6aa39ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374187
