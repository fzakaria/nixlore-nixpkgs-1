From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: ventoy - `ventoy-gui` doesn't run
Date: Tue, 06 Aug 2024 11:39:36 +0000
Message-ID: <332703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332703
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When enabling the GUI under either the `ventoy` or `ventoy-full` package, running `ventoy-gui` doesn't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install ventoy with GUI enabled, e.g. ` (ventoy.override { withGtk3 = true; })` or using `withQt5 = true`
2. run `ventoy-gui` which is now in the path
3. Nothing happens. Shell shows command has exited with an error but no error messages displayed.

### Expected behavior
`ventoy-gui` should open and run, or at least give an error message.

### Additional context
This is somewhat of a duplicate of https://github.com/NixOS/nixpkgs/issues/282036, but am re-doing since that issue was primarily about how to install, and didn't notify maintainer.

### Notify maintainers
@AndersonTorres

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11.20240719.1d9c2c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `""`
 - channels(user): `""`
 - nixpkgs: `/nix/store/l6spwdi1xs20q24fqfi3xwxx0d2x9q2m-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332703
