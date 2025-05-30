From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine{64, Wow}Packages.*: missing support for aarch64-linux
Date: Fri, 30 May 2025 19:56:33 +0000
Message-ID: <412458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412458
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Since version 10.0 `wine` supports `aarch64-linux` with integrated emulation for x86-64 binaries (see [the changelog](https://gitlab.winehq.org/wine/wine/-/releases/wine-10.0)) so that `wine`'s translation layer can be run natively. In wine 10.5 they even add support for large pagesizes, so emulation should work on Asahi Linux without the need for a 4K-pagesize virtual machine a la `muvm`.

Ideally, this should also be workable as a binfmt handler so that  `boot.binfmt.emulatedSystems = ["x86_64-windows"];` will "just work" on aarch64-linux platforms.

### Steps to reproduce

N/A

### Expected behaviour

N/A

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@avnik @bendlas @jmc-figueira @kira-bruneau @7c6f434c @reckenrode 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412458
