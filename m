From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libwacom: checks are flakey
Date: Thu, 18 Jul 2024 10:26:01 +0000
Message-ID: <328140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328140
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Yesterday, two times in a row on two separate machines `libwacom` failed to build because a test failed. The machines were under quite a bit of CPU pressure at the time. It built fine on a re-run of the same drv in both cases.

### Steps To Reproduce
Steps to reproduce the behavior:

Unsure, it's flakey. High system load may be a factor.

### Expected behavior
A clear and concise description of what you expected to happen.

Checks should succeed or fail deterministically.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@NixOS/freedesktop

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

693bc46d169f5af9c992095736e82c3488bf7dbb

Edit: 02fae25be09e93f3ead9a159837457ad62a29e26

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328140
