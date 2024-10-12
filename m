From: "spudnut2000" <spudnut2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unityhub: Unity Hub logging out after fully closing every time
Date: Sat, 12 Oct 2024 04:09:59 +0000
Message-ID: <348032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348032
X-GitHub-Login: spudnut2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When fully exiting Unity Hub from the unityhub package, it logs out and you must sign in again when reopening it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add the unityhub pkg
2. sign in to the hub
3. completely close the hub (closing the window keeps a background process running, if you have a toolbar you can right click and "Quit" from there)
4. Open unityhub to see the login screen again

### Expected behavior
Account stays signed in after closing the Unity hub.

### Notify maintainers

@tesq0 @huantianad

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.05 (Uakari), 24.05.5596.d51c28603def`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348032
