From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meilisearch no-analytic options changed
Date: Sat, 16 Nov 2024 17:49:39 +0000
Message-ID: <356522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356522
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

## Steps To Reproduce

Steps to reproduce the behavior:
```
Nov 17 01:24:25 hastur meilisearch[2980302]: error: invalid value '1' for '--no-analytics'
Nov 17 01:24:25 hastur meilisearch[2980302]:   [possible values: true, false]
Nov 17 01:24:25 hastur meilisearch[2980302]: For more information, try '--help'.
Nov 17 01:24:25 hastur systemd[1]: meilisearch.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
```
```
nix-repl> toString true
"1"
```
## Expected behavior

## Screenshots

## Additional context

## Metadata
```
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0-cachyos, NixOS, 24.11 (Vicuna), 24.11.20241030.ccd7e10`
```
## Notify maintainers
@bbenno @happysalada

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356522
