From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ihaskell: Haskell kernel does not start.
Date: Mon, 06 Jan 2025 00:08:53 +0000
Message-ID: <371300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371300
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

ihaskell-notebook of ihaskell can not start Haskell kernel, because the path of the package dataset is wrong.
```
[nix-shell:~/git/nixpkgs]$ ihaskell-notebook
...
[I 2025-01-06 08:51:32.825 ServerApp] Creating new notebook in
[I 2025-01-06 08:51:37.841 ServerApp] Kernel started: 3babcd1c-2ba8-4826-aaf3-53f0a3328cf7
ihaskell: can't find a package database at /nix/store/5ajlcg7s7r56i1sinskis01bl5d05qr1-ghc-9.6.6-with-packages/lib/*/package.conf.d
[I 2025-01-06 08:51:40.824 ServerApp] AsyncIOLoopKernelRestarter: restarting kernel (1/5), new random ports
ihaskell: can't find a package database at /nix/store/5ajlcg7s7r56i1sinskis01bl5d05qr1-ghc-9.6.6-with-packages/lib/*/package.conf.d
[I 2025-01-06 08:51:43.851 ServerApp] AsyncIOLoopKernelRestarter: restarting kernel (2/5), new random ports
ihaskell: can't find a package database at /nix/store/5ajlcg7s7r56i1sinskis01bl5d05qr1-ghc-9.6.6-with-packages/lib/*/package.conf.d
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Run `nix-shell -p ihaskell`
2. Run `ihaskell-notebook`
3. Open a notebook of haskell.

## Expected behavior

Be able to start Haskell kernel.

## Screenshots

## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371300
