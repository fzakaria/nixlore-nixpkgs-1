From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-initrd: LUKS passwords are not re-used when entered incorrectly once
Date: Sat, 13 Jan 2024 18:51:18 +0000
Message-ID: <280785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280785
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

If the wrong password is entered once, systemd-initrd's LUKS unlock no longer re-uses passwords.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot systemd-initrd with multiple LUKS disks
2. Enter wrong password
3. Enter correct password

### Expected behavior
A clear and concise description of what you expected to happen.

It should unlock all disks using the correct password without re-prompting

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@RaitoBezarius @ElvishJerricco

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280785
