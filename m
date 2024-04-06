From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.accelerate (with ROCm)
Date: Sat, 06 Apr 2024 14:21:20 +0000
Message-ID: <302115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302115
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build --impure --expr '(import (builtins.getFlake "nixpkgs") { config.rocmSupport = true; }).python3Packages.accelerate'`

### Build log

https://gist.github.com/vikanezrimaya/9c3ef4df90db445489ed71418e275c7e

### Additional context

This is also reproducible with accelerate 0.29.1 from #301948.

### Notify maintainers
@bcdarwin

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302115
