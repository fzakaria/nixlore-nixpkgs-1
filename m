From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv can not be opened on x86_64-darwin
Date: Mon, 18 Nov 2024 03:44:48 +0000
Message-ID: <356860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356860
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
```bash
$ open ./result/Applications/mpv.app
_LSOpenURLsWithCompletionHandler() failed with error -54.
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. open mpv on x86_64_darwin

## Expected behavior

Open successfully.

## Screenshots

https://github.com/user-attachments/assets/a9fe4814-8718-426f-8996-f352e9a9e28e

## Additional context

mpv-unwrapped doesn't have this problem.

Related: https://github.com/NixOS/nixpkgs/pull/352795

## Metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.1.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/hfz1qqd0z8amlgn8qwich1dvkmldik36-source`

## Notify maintainers

@AndersonTorres @fpletz @globin @ma27 @tadeokondrak

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356860
