From: "Eddio0141" <Eddio0141@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libTAS can't start games : "Could not start dynamically linked executable"
Date: Sun, 21 Jan 2024 20:16:43 +0000
Message-ID: <282680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282680
X-GitHub-Login: Eddio0141
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Game fails to open when "Start" is clicked with the error `could not start dynamically linked executable`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open libTAS on the terminal
2. On libTAS, set "Game executable" path to a game, which for my test I chose "Buckshot Roulette" v1.1
3. Click "Start", check terminal

### Expected behavior
Game runs with libTAS hooks

### Additional context
Exact output
```console
Could not start dynamically linked executable: /home/yuu/Games/BuckshotRoulette/v1.1/Buckshot Roulette.x86_64
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
Attempt 1: Couldn't connect to socket.
Game couldn't start properly.
```
### Notify maintainers
@skyrina

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.73, NixOS, 24.05 (Uakari), 24.05.20240119.bbe7d8f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(yuu): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282680
