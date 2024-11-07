From: "petertrotman" <petertrotman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thonny: ModuleNotFoundError: No module named 'distutils'
Date: Thu, 07 Nov 2024 10:57:31 +0000
Message-ID: <354203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354203
X-GitHub-Login: petertrotman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Thonny uses the distutils module to fetch information about modules to install. However, since python312, distutils is no longer included as a standard module. Since Thonny depends on 'python3' it uses python312 by default. Either distutils needs to be explicitly included in the package.nix, or python311 should be specified.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Thonny
2. Tools -> Manage packages...
3. Inspect any package

### Expected behavior
Thonny should be able to retrieve information about the package.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@leenaars

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354203
