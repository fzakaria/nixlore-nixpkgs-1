From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bwrap: Unexpected capabilities but not setuid, old file caps config? when run in bspwm
Date: Thu, 16 May 2024 12:53:45 +0000
Message-ID: <312195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312195
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
if i try to run steam or bwrap i get the error : bwrap: Unexpected capabilities but not setuid, old file caps config?.
it only happen when doing so from bspwm, i guess it may be related to that cap_sys_nice kde patch

### Expected behavior
it should just run

### Screenshots

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 23.11 (Tapir), 23.11.7122.9ddcaffecdf0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - channels(alkeryn): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312195
