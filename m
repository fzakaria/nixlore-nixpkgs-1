From: "ineiti" <ineiti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: Bun on non-AVX/AVX2 architectures
Date: Sun, 24 Mar 2024 12:03:18 +0000
Message-ID: <298612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298612
X-GitHub-Login: ineiti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The current build for bun is optimized for AVX/AVX2, and if it's run on an architecture which doesn't support these instructions, bun crashes.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install bun on an old system
2. Run it

### Expected behavior
Bun should be able to run also on non-AVX/AVX2 systems

### Additional context
See also #215517 and #202331

One could either
- compile the `bun` package like the `bun-baseline`
- add a new package to nixpkgs with the name `bun-baseline`

### Notify maintainers

@DAlperin @jk @thilobillerbeck @cdmistman @coffeeispower

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298612
