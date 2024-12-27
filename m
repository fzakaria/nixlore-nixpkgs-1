From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cnijfilter2
Date: Fri, 27 Dec 2024 21:50:01 +0000
Message-ID: <368651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368651
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce
Try to build cnijfilter2

Steps to reproduce the behavior:

1. build cnijfilter2

## Build log

fails here
```
keytext.c: In function 'CheckFileExists':
keytext.c:57:32: error: implicit declaration of function 'malloc' [-Wimplicit-function-declaration]
   57 |         full_filename = (char*)malloc( full_filename_len );
      |                                ^~~~~~
```
and here
```
keytext.c:70:9: error: implicit declaration of function 'free' [-Wimplicit-function-declaration]
   70 |         free(full_filename);
      |         ^~~~
```
## Additional context

Gentoo fixed this [here](https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=d034f6ce2dd0ca63edd29156445f95d6d07dbbf4)
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

@infinisil

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368651
