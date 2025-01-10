From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ghostwriter segfault
Date: Fri, 10 Jan 2025 08:09:12 +0000
Message-ID: <372588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372588
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
```
[     0.084 2312233 ghostwriter ] INFO      Backup files will be stored in "/home/pc/.local/share/ghostwriter/backups/"
/tmp/nix-shell-2306081-0/rc : ligne 3 : 2312233 Segmentation fault      (core dumped)ghostwriter
```
## Steps To Reproduce

`nix-shell -p kdePackages.ghostwriter --run ghostwriter`

## Expected behavior

## Screenshots

## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

@ttuegel

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372588
