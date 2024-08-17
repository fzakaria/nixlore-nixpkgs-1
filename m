From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: There are errors in native compliation of emacsPackages.color-theme-solarized
Date: Sat, 17 Aug 2024 16:16:47 +0000
Message-ID: <335408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335408
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of https://github.com/NixOS/nixpkgs/issues/335442
### Steps To Reproduce
```bash
nix build --include nixpkgs='flake:github:nixos/nixpkgs?rev=c3aa7b8938b17aebd2deecf7be0636000d62a2b9' --impure --expr '(import <nixpkgs> { }).emacsPackages.color-theme-solarized.overrideAttrs { ignoreCompilationError = false; }'
```
### Expected behavior
No errors in native compliation of emacsPackages.color-theme-solarized

### Notify maintainers

@AndersonTorres

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335408
