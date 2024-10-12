From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.mat2
Date: Sat, 12 Oct 2024 11:52:53 +0000
Message-ID: <348081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348081
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `python312Packages.mat2`
2. failed at `pytestCheckPhase`

### Build log

[81dvyhvgb53izxssa0z0q9li141lhxdf-python3.12-mat2-0.13.4.txt](https://github.com/user-attachments/files/17349869/81dvyhvgb53izxssa0z0q9li141lhxdf-python3.12-mat2-0.13.4.txt)

### Additional context

https://gitlab.alpinelinux.org/alpine/aports/-/merge_requests/72661
It seems that apline linux has the same problem.

### Notify maintainers

@dotlambda

### Metadata

https://hydra.lostattractor.net/build/73827

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348081
