From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rawtherapee: cannot open DNG files
Date: Tue, 08 Jul 2025 06:35:33 +0000
Message-ID: <423413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423413
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

If I install RawTherapee from flatpak, I can use it to process DNG images.

If I install the NixOS package, I can't.

In both cases, dng is in the list of file formats to support:

https://github.com/user-attachments/assets/fe3c6ebf-c867-4839-b254-8672068921e5

The DNG format is not only supported, but [recommended by RawTherapee](https://rawpedia.rawtherapee.com/How_to_convert_raw_formats_to_DNG).

### Steps to reproduce

Open a folder with dng and jpg files. Only jpg ones are displayed in the file explorer.

### Expected behaviour

DNG supported.

### Screenshots

https://github.com/user-attachments/assets/3dde6584-f96c-4a6b-9a2a-9800bb96fbdf

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.05 (Warbler), 25.05.20250705.29e2900`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/0if5dcj3vd4887n2rfj3ja5jx0vfb282-source`

### Notify maintainers

@jcumming @2chilled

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423413
