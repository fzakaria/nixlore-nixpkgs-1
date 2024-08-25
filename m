From: "calvingg-c" <calvingg-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot add exiftool.exe binary to digiKam
Date: Sun, 25 Aug 2024 19:28:32 +0000
Message-ID: <337318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337318
X-GitHub-Login: calvingg-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

When attempting to add exiftool to digikam, digikam reports that exiftool.exe is not present when it is present in file explorer
### Steps To Reproduce
Steps to reproduce the behavior:
1. download digikam and exiftool
2. extract exiftool to C:\Program Files and rename exiftool binary
3. attempt to add exiftool.exe to digiKam

### Expected behavior
See and select exiftool.exe to add

### Screenshots
If applicable, add screenshots to help explain your problem.
![bug](https://github.com/user-attachments/assets/57a2a3f6-fad1-4c4a-829b-7f7d8a12a9db)
The exiftool.exe binary is present, but cant be found

### Additional context
Windows 10, fresh install of both programs

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/337318
