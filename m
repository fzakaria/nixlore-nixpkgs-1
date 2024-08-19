From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox crashes on wayland with NVIDIA due egl-wayland update and related sync issue
Date: Mon, 19 Aug 2024 11:31:19 +0000
Message-ID: <335791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335791
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Firefox crashes on wayland when using an NVIDIA card through egl-wayland. This issue has been partially addressed upstream and on other distributions, some patches are available. Refer to:

- https://gitlab.freedesktop.org/mesa/mesa/-/issues/11541
- https://gitlab.archlinux.org/archlinux/packaging/packages/firefox/-/issues/7

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch firefox on wayland with egl-wayland (NVIDIA)
2. Toggle fullscreen -> crash

### Notify maintainers

@edolstra @lovesegfault @mweinelt 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335791
