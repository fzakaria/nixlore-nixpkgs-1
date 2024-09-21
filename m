From: "DUOLabs333" <DUOLabs333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang 18 does not have flag `-fno-objc-msgsend-selector-stubs`
Date: Sat, 21 Sep 2024 03:58:14 +0000
Message-ID: <343418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343418
X-GitHub-Login: DUOLabs333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
See title --- trying to built with that flag fails

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `clang++ -fno-objc-msgsend-selector-stubs`

### Expected behavior
Clang gained support for this flag with LLVM 16, so I expected the flag to exist by 18.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
I can't find the list for clang-18 in particular

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.4.0, macOS 11.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/Users/system/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343418
