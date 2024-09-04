From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dwl` fails to build in custom flake
Date: Wed, 04 Sep 2024 12:03:58 +0000
Message-ID: <339520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339520
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Derivation `dwl` does not pass correct arguments to `wayland-scanner`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build the modified `dwl` package in my Flake:
2. `nix run github:shymega/shypkgs-public#dwl`
3. Wait for it to download from Codeberg and build.
4. You will then see that `wayland-scanner` is not being passed the correct arguments.

### Expected behavior

For `dwl` to build.

### Screenshots

No screenshots, but I have a log I've attached to the issue.

### Additional context

Logs:

[dwl-build.log](https://github.com/user-attachments/files/16869908/dwl-build.log)

### Notify maintainers

cc: @AndersonTorres

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.05 (Uakari), 24.05.20240830.6e99f2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339520
