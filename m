From: "soumyadeep70" <soumyadeep70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/amdvlk: support32Bit.enable isn't applied
Date: Tue, 01 Apr 2025 06:48:48 +0000
Message-ID: <395087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395087
X-GitHub-Login: soumyadeep70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

In the amdvlk module the module option "support32Bit.enable" is defined but isn't applied inside config. So, It doesn't actually enable 32 bit support.


### Steps to reproduce

[module_link](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/hardware/amdvlk.nix)

### Expected behaviour

The option should be applied using "hardware.graphics.enable32Bit"

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

not relevant

### Notify maintainers

@JohnRTitor 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/395087
