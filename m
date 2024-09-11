From: "pacjo" <pacjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom quits immediately with `INTERPRETER PANIC - Unable to load font`
Date: Wed, 11 Sep 2024 14:02:20 +0000
Message-ID: <341200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341200
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Launching zoom only prints `INTERPRETER PANIC - Unable to load font` before exiting.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p zoom`
2. `zoom`
3. see error

### Expected behavior

Launching.

### Screenshots
```shell
~ ❯ nix-shell -p zoom

via ❄️  impure (shell) 
~ ❯ zoom

INTERPRETER PANIC - Unable to load font -*-helvetica-medium-r-*-*-14-*-*-*-*-*-*-* or fall back to 8x13 (PC = #0)


via ❄️  impure (shell) 
~ ❯ 
```
### Notify maintainers

@bjornfor @AndersonTorres (with no official maintainers I see you as touching this most recently)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.05 (Uakari), 24.05.4469.6e99f2a27d60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341200
