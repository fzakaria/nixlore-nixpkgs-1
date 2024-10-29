From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: drkonqi fails to get crash data: org.kde.drkonqi: Unable to find an internal debugger that can work with the crash backend
Date: Tue, 29 Oct 2024 03:04:28 +0000
Message-ID: <352013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352013
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Whenever a KDE app crashes, drkonqi fails to get the crash data (for reporting) because of `org.kde.drkonqi: Unable to find an internal debugger that can work with the crash backend` (seen in the journalctl log)

### Steps To Reproduce
Steps to reproduce the behavior:
1. KDE app crashes (in this case, neochat)
2. DrKonqi window appears
3. See the message in the window and in the journal

### Expected behavior
DrKonqi can get the crash data, for reporting

### Screenshots
![image](https://github.com/user-attachments/assets/9d697b36-4bf6-42d7-904f-c4022d351c1d)

### Notify maintainers

@ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-zen1, NixOS, 24.11 (Vicuna), 24.11.20241025.18536bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/wb6agba4kfsxpbnb5hzlq58vkjzvbsk6-source`


Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352013
