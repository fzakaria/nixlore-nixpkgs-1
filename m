From: "alastortenebris" <alastortenebris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QT Applications Cannot Launch QT Applications Installed On The Host System
Date: Sat, 24 May 2025 03:18:55 +0000
Message-ID: <410390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410390
X-GitHub-Login: alastortenebris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When using a nix installed qt app, attempting to launch a qt app installed on the host system throws a `This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, xcb, wayland-egl, wayland.` error.

### Steps to reproduce

Install a QT App (Let's use Calibre for example).
Have Calibre attempt to open the containing folder.

### Expected behaviour

Dolphin (the host file manager) opens.

### Screenshots

_No response_

### Relevant log output

```console
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, xcb, wayland-egl, wayland.
```

### Additional context

I also tested this with nomacs. The QT app failed to launch with the error above, but the GTK app launched with no issues.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6-105.bazzite.fc42.x86_64, Bazzite, 42.20250522.0 (Kinoite), Stable (F42.20250522)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/baj76wzp79rg1l7lvygym26mz95a6czz-nixpkgs/nixpkgs`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/410390
