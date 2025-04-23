From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beeper: should not try to autoupdate
Date: Wed, 23 Apr 2025 09:43:49 +0000
Message-ID: <401086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401086
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

beeper auto update mechanism tries to update beeper, but should not.

### Steps to reproduce

run an old version of beeper (should be newer than v4 and older than the current version, current nixpkgs version v4.0.623 for example). login and go to settings -> about.

### Expected behaviour

beeper should not try to update. I think it shoud be relativly straightforward to patch that out or disable it.

### Screenshots

![Image](https://github.com/user-attachments/assets/ee7c2f24-e327-4dbc-87da-94bff1104bc4)
![Image](https://github.com/user-attachments/assets/5701bd46-be56-46ee-8735-9af0b308257a)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.24, NixOS, 25.05 (Warbler), 25.05.20250421.c11863f`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.1`
- nixpkgs: `/nix/store/kcmmd6alr3lx56vkf72503h3pxgf6iv4-source`

### Notify maintainers

@jshcmpbll @mjm @edmundmiller @zh4ngx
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
GitHub: https://github.com/NixOS/nixpkgs/issues/401086
