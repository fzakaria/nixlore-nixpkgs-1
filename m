From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kubo: uses IFD
Date: Mon, 07 Oct 2024 06:50:54 +0000
Message-ID: <347024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347024
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
services.kubo.enable uses IFD

https://github.com/NixOS/nixpkgs/blob/2977943aebf4955c27c156df4d84d2e7758f7c01/nixos/modules/services/network-filesystems/kubo.nix#L7-L13

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable services.kubo.enable

### Expected behavior
services.kubo.enable does not use IFD

### Screenshots
![image](https://github.com/user-attachments/assets/c50ba453-1ba3-4ecd-9d36-fe70d8555132)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@Luflosi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/347024
