From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/etc: system.etc.overlay.enable make system unable to login after reboot
Date: Sun, 25 Aug 2024 11:09:25 +0000
Message-ID: <337226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337226
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

system.etc.overlay.enable make system unable to login after reboot

### Steps To Reproduce
Steps to reproduce the behavior:
1. Turn on overlays
```
system.etc.overlay = {
   enable = true;
   mutable = true;
};
```
2. switch, reboot
3. try to login

### Expected behavior
I expect, that I able to log in

### Additional context
I have `users.mutableUsers = true` if this matters.

### Notify maintainers
@nikstur 

### Metadata
My build based on top of 771c5644e82f5cfba6673771f7dab77c5c46995f from master branch

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337226
