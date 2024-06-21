From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: runtime failure: reuse
Date: Fri, 21 Jun 2024 10:33:25 +0000
Message-ID: <321476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321476
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. be on latest nixpkgs-unstable
2. run `reuse`

### Build log
```
Traceback (most recent call last):
  File "/nix/store/qwh3j35j9y6hr21iwxw4qri4rgqhdqj2-python3.11-reuse-3.0.2/bin/.reuse-wrapped", line 6, in <module>
    from reuse._main import main
  File "/nix/store/qwh3j35j9y6hr21iwxw4qri4rgqhdqj2-python3.11-reuse-3.0.2/lib/python3.11/site-packages/reuse/_main.py", line 19, in <module>
    from . import (
  File "/nix/store/qwh3j35j9y6hr21iwxw4qri4rgqhdqj2-python3.11-reuse-3.0.2/lib/python3.11/site-packages/reuse/_annotate.py", line 27, in <module>
    from jinja2 import Environment, FileSystemLoader, Template
ImportError: cannot import name 'Environment' from 'jinja2' (/nix/store/pijcjn1cv7xfqffhl76rlqdd9hk0rb1g-python3.11-jinja2-3.1.4/lib/python3.11/site-packages/jinja2/__init__.py)
```
### Notify maintainers

@FlorianFranzen @Luflosi

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321476
