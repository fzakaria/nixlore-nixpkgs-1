From: "zentag" <zentag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cura: Python package (dep?) marked as broken (NixOS)
Date: Mon, 03 Feb 2025 17:48:53 +0000
Message-ID: <379147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379147
X-GitHub-Login: zentag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Error: package 'python3.12-libarcus-4.12.0' in /nix/store/(hash)-source/pkgs/development/python-modules/libarcus/default.nix/default.nix:43 is marked as broken. 

Cura prevents home manager build or system build (whichever it is installed from).

### Steps to reproduce

Put cura into your pkgs list (either on HM user installed or nixos system-wide)

### Expected behaviour

Installs cura and completes build

### Screenshots

![Image](https://github.com/user-attachments/assets/2cb8f561-f1dd-482f-8316-9ba8a7eb3e39)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

![Image](https://github.com/user-attachments/assets/3f9251dc-5393-4336-bd31-89e68a75885f)

### Notify maintainers

@gebner 
@abbradar 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/379147
