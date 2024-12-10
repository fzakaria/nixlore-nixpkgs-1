From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prs: no longer able to find skim at runtime
Date: Tue, 10 Dec 2024 23:07:05 +0000
Message-ID: <364057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364057
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

If you give `prs` an ambiguous name for a secret, it tries to invoke `skim` to let the user change the desired secret to reveal.

However, this broke somewhat recently:
```
# (use prs to create secrets named `delta1`, and `delta2`.

❯ prs clip delta
thread 'main' panicked at cli/./src/util/select_skim_bin.rs:57:10:
failed to spawn skim: Os { code: 2, kind: NotFound, message: "No such file or directory" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
````

I'm filing this partially because nothing jumped out at me in the nixpkgs AND prs changelogs.

## Steps To Reproduce

Steps to reproduce the behavior:

1. ...
2. ...
3. ...

## Expected behavior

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
GitHub: https://github.com/NixOS/nixpkgs/issues/364057
