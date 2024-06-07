From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox ignores value of widget.use-xdg-desktop-portal.file-picker
Date: Fri, 07 Jun 2024 22:11:27 +0000
Message-ID: <318109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318109
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Firefox uses the gtk file picker instead of the portal one, even with widget.use-xdg-desktop-portal.file-picker set to 1 and widget.use-xdg-desktop-portal set to true

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install firefox
2. set the above settings
3. select the open file dialogue

### Expected behavior
On kde using the qt file picker

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.160, NixOS, 24.11 (Vicuña), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(me): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/5jgh89kgmrb687c254wxdac4cj5hqjw8-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318109
