From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: createrepo_c
Date: Mon, 30 Dec 2024 07:26:01 +0000
Message-ID: <369316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369316
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `createrepo_c`

## Build log

Build Log
```
       > /build/source/src/sqlite.c: In function 'cr_sqlite3_bind_text':
       > /build/source/src/sqlite.c:76:16: error: implicit declaration of function 'xmlCheckUTF8' []
       >    76 |     } else if (xmlCheckUTF8((const unsigned char *) orig_content)
       >       |                ^~~~~~~~~~~~
       > [ 34%] Building C object src/CMakeFiles/libcreaterepo_c.dir/xml_dump_primary.c.o
       > make[2]: *** [src/CMakeFiles/libcreaterepo_c.dir/build.make:286: src/CMakeFiles/libcreaterepo_c.dir/sqlite.c.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:271: src/CMakeFiles/libcreaterepo_c.dir/all] Error 2
       > make: *** [Makefile:146: all] Error 2
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11, NixOS, 25.05 (Warbler), 25.05.20241217.4989a24`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/9bdl6wa2qck3q0f7l892plk5lwy3pvx1-source`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369316
