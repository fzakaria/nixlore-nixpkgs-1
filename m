From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages: `justStaticExecutables` doesn't work together with `enableExecutableProfiling`
Date: Mon, 01 Jul 2024 14:25:34 +0000
Message-ID: <323817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323817
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When having both of them enabled, ghc fails with:
```
┃        > bla/Module.hs:29:1: error:
┃        >     Could not find module ‘The.Module`
┃        >     Perhaps you haven't installed the profiling libraries for package ‘the-package’?
┃        >     Use -v (or `:set -v` in ghci) to see a list of the files searched for.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. enable executable profiling
2. enable static executables

### Expected behavior

both of them should go together

### Notify maintainers

@maralorn @sternenseemann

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
GitHub: https://github.com/NixOS/nixpkgs/issues/323817
