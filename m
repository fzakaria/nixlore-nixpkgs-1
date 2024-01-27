From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documenso cannot be started on NixOS
Date: Sat, 27 Jan 2024 22:53:54 +0000
Message-ID: <284354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284354
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. compute the out path of Documenso (e.g., via `nix repl`)
2. `cd` to that path.
3. Try to run `npm run start`

### Expected behavior

Documenso should work locally on port 3000.

### Additional context

It looks like it's working first, but when you try to interact with it, it spits out [this error](https://gist.github.com/alxpettit/ac5f6b0fd70a5f863403adb38cae3e4f).

Key log segment:
```
PrismaClientInitializationError: Query engine library for current platform "linux-nixos" could not be found.
You incorrectly pinned it to linux-nixos
```
### Notify maintainers

@happysalada

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 23.11 (Tapir), 23.11.20231221.0b3d618`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nixPath`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284354
