From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firejail --appimage tries to execute /bin/bash
Date: Sun, 03 Mar 2024 21:21:10 +0000
Message-ID: <293090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293090
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
firejail --appimage tries to execute /bin/bash

### Steps To Reproduce
1. Enable firejail
2. Run firejail --appimage <AppImage>

### Expected behavior
The app image runs under firejail

### Additional context
```
Error: dumpable process
Remove read permission on fseccomp executable
Error: dumpable process
Remove read permission on fsec-optimize executable
exec: Failed to execute process '/run/firejail/appimage/AppRun': The file specified the interpreter '/bin/bash', which is not an executable command.
Error: cannot run the sandbox
```
### Notify maintainers
@7c6f434c

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.18, NixOS, 24.05 (Uakari), 24.05pre590113.1536926ef562`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293090
