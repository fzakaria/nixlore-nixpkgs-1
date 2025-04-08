From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bluej: gio errors when opening a project
Date: Tue, 08 Apr 2025 01:38:20 +0000
Message-ID: <396968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396968
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Run bluej and click `File` -> `Open Project`, bluej will freeze and crash unexpectedly with this error:
```
No GSettings schemas are installed on the system
```

### Steps to reproduce

Run bluej and click `File` -> `Open Project`

### Expected behaviour

A file browser dialog should open

### Screenshots

_No response_

### Relevant log output

```console
(java:37689): GLib-GIO-ERROR **: 18:35:51.428: No GSettings schemas are installed on the system
[1]    37689 trace trap (core dumped)  nix run nixpkgs#bluej
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.12-asahi, NixOS, 25.05 (Warbler), 25.05.20250219.f0d609c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/nix/store/s8jplygwghd8lazaa5rm8c6z32r5siyz-source`

### Notify maintainers

@chvp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/396968
