From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blink-cmp: match fuzzy finder with correct version
Date: Sun, 29 Dec 2024 19:33:10 +0000
Message-ID: <369219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369219
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

blink-cmp is a plugin that builds a rust package `blink-fuzzy-lib` is an input derivation.
When the versions are missmatched neovim throws an error like this:
```
...es/start/blink.cmp/lua/blink/cmp/fuzzy/download/init.lua:27: 
Detected an out of date or missing fuzzy matching library. Can't download from github due to not being on a git tag and no `fuzzy.prebuilt_binaries.force_version` is set.
Either run `cargo build --release` via your package manager, switch to a git tag, or set `fuzzy.prebuilt_binaries.force_version` in config. See the docs for more info.
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Install the plugin in any way. I am willing to provide a nixvim configuration if it helps.

## Expected behavior

no errors

## Screenshots

## Additional context

blink-cmp does actually have a flake. maybe it's possible to pull hashes from there?

## Metadata

## Notify maintainers

 - @balssh
 - @redxtech
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369219
