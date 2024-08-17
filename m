From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: There are errors in native compliation of emacsPackages.session-management-for-emacs
Date: Sat, 17 Aug 2024 16:51:28 +0000
Message-ID: <335421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335421
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of https://github.com/NixOS/nixpkgs/issues/335442

### Steps To Reproduce

- Wait for https://github.com/NixOS/nixpkgs/pull/335420 to be merged
- run this:
```bash
nix build --include nixpkgs='flake:github:nixos/nixpkgs?rev=8d28adedd09dccdebed70d1101427d1f9c925396' --impure --expr '(import <nixpkgs> { }).emacsPackages.session-management-for-emacs.overrideAttrs { ignoreCompilationError = false; }'
```
### Expected behavior
No errors in native compliation of emacsPackages.session-management-for-emacs

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335421
