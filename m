From: "Ciflire" <Ciflire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDL2_ttf failing to compile C
Date: Sun, 17 Mar 2024 16:12:10 +0000
Message-ID: <296692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296692
X-GitHub-Login: Ciflire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Failing to compile C using SDL2_ttf because of relative path in include

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a project using SDL2_ttf
2. try to compile
3. get the following error
```
/nix/store/n7abd7wf1wavllgyrnifv45xknadd3ps-SDL2_ttf-2.20.2/include/SDL2/SDL_ttf.h:39:10: fatal error: SDL.h: No such file or directory
   39 | #include "SDL.h"
      |          ^~~~~~~
compilation terminated.
make: *** [makefile:23: ta] Error 1
```
### Expected behavior
That it compiles ?

### Notify maintainers
@sternenseemann
@reckenrode

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
    nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0, NixOS, 24.05 (Uakari), 24.05.20240314.d691274`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixpkgs"`
 - channels(ciflire): `""`
 - nixpkgs: `/nix/store/9mf8fkjw3vw1gm4s6j5fqlwrv5wf2knf-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296692
