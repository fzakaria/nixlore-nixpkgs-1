From: "imoBooze" <imoBooze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vorta is missing icons
Date: Mon, 04 Nov 2024 03:30:55 +0000
Message-ID: <353568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353568
X-GitHub-Login: imoBooze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I noticed that Vorta's icons are now missing. The logs are filled with `QImage::scaleHeight: Image is a null image`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Vorta

### Expected behavior
Vorta's icons should be shown. The Qt icon theme that is set does not appear to have any effect.

### Screenshots
![image](https://github.com/user-attachments/assets/343375ea-1368-4c37-9d98-be22b1b8d957)
![image](https://github.com/user-attachments/assets/26ee060f-0080-4827-96c0-ee2d40ac2a41)

### Notify maintainers
@Ma27
Vorta does not seem to have any recent updates, so perhaps something else caused this?

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-zen1, NixOS, 24.11 (Vicuna), 24.11.20241102.7ffd9ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `""`
 - nixpkgs: `/nix/store/zq2axpgzd5kykk1v446rkffj3bxa2m2h-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353568
