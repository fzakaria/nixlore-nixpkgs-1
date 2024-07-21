From: "ndom91" <ndom91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `rustdesk` derivation dependency from GitHub no longer exists (user deleted their account)
Date: Sun, 21 Jul 2024 10:48:30 +0000
Message-ID: <328884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328884
X-GitHub-Login: ndom91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When attmepting to install `rustdesk` from `nixpkgs-24.05` I'm receiving an error about `"https://github.com/fufesou/rdev" not found..`.

When manually attempting to visit [the repo](https://github.com/fufesou/rdev) it seems its totally gone. Same for the user.

### Steps To Reproduce

1. Add `rustdesk` to system packages and execute a rebuild-switch, for example.

### Expected behavior

- Rustdesk installs successfully

### Additional context

Here's the derivation from `nixpkgs`: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/remote/rustdesk/default.nix#L61

Notice the `rdev` dependency. It seems to be a vendored Cargo crate

### Notify maintainers

@ocfox @leixb

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.05 (Uakari), 24.05.20240702.706eef5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/0z4i8wyg3ymm7kkb1gk2wyh08x230c6z-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328884
