From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm: some times I cannot unlock screen after locking via Super+L in gnome
Date: Mon, 24 Mar 2025 12:03:23 +0000
Message-ID: <392692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392692
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Using gnome desktop under wayland with automatic login enabled.
When I've got to leave my computer unattended I tend to lock screen via keyboard key-comb `Super+L`.
Sometimes when I type my password it unlocks the screen without problems but sometimes (even after having worked ok before in the same session) it shows a spinning circle and it can't unlock the screen.
I have to change to another tty and manually restart `displaymanager.service`.
I can't see anything in the logs.

### Steps to reproduce

Lock the screen, sometimes it can be unlocked sometimes it can't.

### Expected behaviour

Always unlock the screen.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 24.11 (Vicuna), 24.11.20250323.f0946fa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-23.11, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/fnc4632ncr5k5la19gp2gb255dx8pi9x-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/392692
