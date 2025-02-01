From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/programs: programs.chromium.enablePlasmaBrowserIntegration should specify that it also works for Chrome,, Brave, etc
Date: Sat, 01 Feb 2025 17:49:21 +0000
Message-ID: <378590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378590
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Atm, it doesn't, so I thought I had to wire it up for myself, since I use Google Chrome. I decided to check how the module worked, and turns out it does work for Chrome and also Brave, but I had no idea of knowing this otherwise.

### Steps to reproduce

Just check the module code @ around https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/chromium.nix#L134, and the description for the option https://github.com/NixOS/nixpkgs/blob/9d3ae807ebd2981d593cddd0080856873139aa40/nixos/modules/programs/chromium.nix#L27




### Expected behaviour

The description on search.nixos.org for the option says that it works for chromium, brave and chrome, perhaps not being under programs.chromium?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250129.9d3ae80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/pgg4vm83q0kr4hxzcwhdgdiv2yfnh3dw-source`


### Notify maintainers

@SuperSandro2000 added the option a long time ago.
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
GitHub: https://github.com/NixOS/nixpkgs/issues/378590
