From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nixos/unl0kr]: Regression with current kernels if DRM backend is not enabled
Date: Thu, 06 Feb 2025 11:59:35 +0000
Message-ID: <379813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379813
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

This bug happens on kernel releases past 6.11

You will NOT be able to use gpu's

### Steps to reproduce

Encrypted setup, (LVM + LUKS preferably) enable unl0kr

### Expected behaviour

Being able to launch GNOME. With or without root.

### Screenshots

![Image](https://github.com/user-attachments/assets/41ce2d0d-8581-44ad-9e55-d5e3db49b7ad)

Independently of model or driver (be it QEMU QXL, amdgpu, nouveau) no GPU's will be usable

### Relevant log output

```console

```

### Additional context

This also happens on NixOS 24.11

### System metadata

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379813
