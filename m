From: "Cal-Nine" <Cal-Nine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't enter X11 session from Wayland sddm
Date: Fri, 11 Oct 2024 09:19:53 +0000
Message-ID: <347884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347884
X-GitHub-Login: Cal-Nine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't enter X11 desktop session (tested Plasma and Cinnamon X11 sessions) from the Wayland-enabled sddm. A black screen appears, then sddm reloads.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable sddm as display manager
2. set `services.displayManager.sddm.wayland.enable = true;`

### Expected behavior
Launch any desktop installed including X11

### Additional context
I believe this is what is happening in issue #340305 but it is hard to tell.

NixOS 24.11 Unstable

### Notify maintainers

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347884
