From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Libraries.scalene
Date: Wed, 10 Jul 2024 19:15:15 +0000
Message-ID: <326167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326167
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Failing in Hydra: see https://hydra.nixos.org/build/265145942

### Build log

```
...
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for scalene-1.5.42.2-cp312-cp312-linux_x86_64.whl
  - nvidia-ml-py not installed
  - nvidia-ml-py3 not installed
```

### Notify maintainers

That would be me. Solved in the original sources, PR coming momentarily.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326167
