From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchPypi - predicted wheel urls return error 404 and pypi.org resets connection
Date: Tue, 24 Sep 2024 13:34:15 +0000
Message-ID: <344218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344218
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Seems out of date as of https://github.com/NixOS/nixpkgs/blob/3290828/pkgs/build-support/fetchpypi/default.nix#L11

### Steps To Reproduce
Steps to reproduce the behavior:
1. See https://github.com/nix-community/poetry2nix/issues/1823

### Expected behavior
Wheels getting found.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344218
