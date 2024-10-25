From: "tko" <tko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: scummvm
Date: Fri, 25 Oct 2024 17:40:57 +0000
Message-ID: <351239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351239
X-GitHub-Login: tko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `scummvm`

### Build log
```
error: builder for '/nix/store/gqvhfmy7d1rvh4ypzshh70i8h6q2qkk5-scummvm-2.8.1.drv' failed with exit code 2;
       last 25 log lines:
       >     C++      engines/ags/plugins/ags_wadjet_util/ags_wadjet_util.o
       >     C++      engines/ags/plugins/ags_waves/ags_waves.o
       >     C++      engines/ags/plugins/ags_waves/data.o
       >     C++      engines/ags/plugins/ags_waves/draw.o
       >     C++      engines/ags/plugins/ags_waves/sound.o
       >     C++      engines/ags/plugins/ags_waves/warper.o
       >     C++      engines/ags/plugins/ags_waves/weather.o
       >     C++      engines/ags/lib/freetype-2.1.3/autohint/ahangles.o
       >     C++      engines/ags/lib/freetype-2.1.3/autohint/ahglobal.o
       >     C++      engines/ags/lib/freetype-2.1.3/autohint/ahglyph.o
       >     C++      engines/ags/lib/freetype-2.1.3/autohint/ahhint.o
       >     C++      engines/ags/lib/freetype-2.1.3/ftgloadr.o
       >     C++      engines/ags/lib/freetype-2.1.3/ftutil.o
       > engines/ags/lib/freetype-2.1.3/autohint/ahglyph.cpp:299:8: error: cannot initialize a variable of type 'char *' with an lvalue of type 'unsigned char *'
       >         char *tag = gloader->current.outline.tags;
       >               ^     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > engines/ags/lib/freetype-2.1.3/autohint/ahglyph.cpp:411:10: error: cannot initialize a variable of type 'char *' with an lvalue of type 'unsigned char *'
       >                         char *tag = source->tags;
       >                               ^     ~~~~~~~~~~~~
       > engines/ags/lib/freetype-2.1.3/autohint/ahglyph.cpp:460:11: error: cannot initialize a variable of type 'short *' with an lvalue of type 'unsigned short *'
       >                         short *end = source->contours;
       >                                ^     ~~~~~~~~~~~~~~~~
       > 3 errors generated.
```
### Additional context

N/A

### Notify maintainers

@peterhoeg

### Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.6.9`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.21.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351239
