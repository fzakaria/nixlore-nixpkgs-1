From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: waydroid-helper: fails to launch
Date: Sun, 16 Mar 2025 20:34:19 +0000
Message-ID: <390486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390486
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`waydroid-helper` crashes on launch.

### Steps to reproduce

1) Add `waydroid-helper` to `environment.systemPackages`.
2) Try to run it.

### Expected behaviour

The program should launch.

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/fpnx8lcvn8kf2p6p95lax6hsvl5knzsq-waydroid-helper-0.1.2/bin/.waydroid-helper-wrapped", line 85, in <module>
    start_gui()
  File "/nix/store/fpnx8lcvn8kf2p6p95lax6hsvl5knzsq-waydroid-helper-0.1.2/bin/.waydroid-helper-wrapped", line 63, in start_gui
    gi.require_version('Adw', '1')
  File "/nix/store/m9y1ffs5jyvra1zc95spdgyxcg852wv1-python3.12-pygobject-3.50.0/lib/python3.12/site-packages/gi/__init__.py", line 122, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Adw not available
```
### Additional context

I'm running Hyprland, so I might not have some assumed GNOME dependency installed.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250309.e3e32b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/g4ppspdl4fy7hnp4jgjl4ll03v7i08w3-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390486
