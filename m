From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-desktop: cannot find vscode installation
Date: Mon, 12 Aug 2024 22:59:17 +0000
Message-ID: <334253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334253
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I installed `github-desktop` from 24.05 branch and `vscode-with-extensions` from master branch. GitHub Desktop cannot find my VSCode installation in the integration settings.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `github-desktop` and `vscode-with-extensions`.
2. Launch GitHub Desktop and open integration settings.
3. See that there are not editors found.

### Expected behavior
Having integration between GitHub Desktop and VSCode.

### Screenshots
![image](https://github.com/user-attachments/assets/c1d00fc9-85d0-469c-abbc-e00831986bfd)

### Additional context

### Notify maintainers

@dan4ik605743

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.103, NixOS, 24.05 (Uakari), 24.05.3787.a781ff33ae25`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334253
