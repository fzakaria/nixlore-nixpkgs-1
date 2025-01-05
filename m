From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mono5
Date: Sun, 05 Jan 2025 16:25:26 +0000
Message-ID: <371175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371175
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *mono5*

## Build log

Build Log
```
gcj_mlc.c: In function 'GC_init_gcj_malloc':
gcj_mlc.c:56:18: warning: unused variable 'i' [-Wunused-variable]
   56 |     register int i;
      |                  ^
gcj_mlc.c: In function 'GC_debug_gcj_malloc':
gcj_mlc.c:210:9: error: implicit declaration of function 'GC_start_debugging'; did you mean 'GC_store_debug_info'? [-Wimplicit-function-declaration]
  210 |         GC_start_debugging();
      |         ^~~~~~~~~~~~~~~~~~
      |         GC_store_debug_info
make[3]: *** [Makefile:710: gcj_mlc.lo] Error 1
```
[zhc9zir4qmyvy6dsjz02pssc2v636zf1-mono-5.20.1.34.log](https://github.com/user-attachments/files/18310833/zhc9zir4qmyvy6dsjz02pssc2v636zf1-mono-5.20.1.34.log)

## Additional context

Related: https://github.com/NixOS/nixpkgs/issues/371172

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

## Notify maintainers

@thoughtpolice, @obadz

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371175
