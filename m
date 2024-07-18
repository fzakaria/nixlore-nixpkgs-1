From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mangal
Date: Thu, 18 Jul 2024 23:08:52 +0000
Message-ID: <328283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328283
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build mangal

### Build log
```
mangal> evaling implicit 'postInstall' string hook
mangal> panic: panic: panic: mkdir /homeless-shelter: permission deniedmkdir /homeless-shelter: permission denied
mangal> mkdir /homeless-shelter: permission deniedgoroutine
mangal> 1
mangal> goroutine  [
mangal> 1runninggoroutine  [1]:
mangal>  [runningrunning]:
mangal> ]:
mangal> github.com/samber/lo.mustgithub.com/samber/lo.mustgithub.com/samber/lo.must((({{0xed91e00xed91e0, , {0xc0003be0f00xc0003be0f00xed91e0}}, , , {{0xc0003be0f00x00x0}, , , 0x00x0{, , 0x00x00x0, }}0x0)
mangal> ,       )
mangal> github.com/samber/lo@v1.37.0/errors.go0x0       :}github.com/samber/lo@v1.37.0/errors.go53)
mangal> : +     0x1df53github.com/samber/lo@v1.37.0/errors.go
mangal>  +:0x1df53
mangal>  +github.com/samber/lo.Must00x1df(
mangal> ...github.com/samber/lo.Must0)
mangal> github.com/samber/lo.Must0(     (...github.com/samber/lo@v1.37.0/errors.go...)
mangal> :)
mangal> 72
mangal> github.com/samber/lo@v1.37.0/errors.gogithub.com/samber/lo@v1.37.0/errors.go:github.com/metafates/mangal/where.mkdir72:(
mangal> 72github.com/metafates/mangal/where.mkdir
mangal> ({0xc000043500{, 0xc0000434e00x1f, }0x1f)
mangal> }       )
mangal> github.com/metafates/mangal/where/where.go      :github.com/metafates/mangal/where/where.go18: +github.com/metafates/mangal/where.mkdir180x4f +
mangal> (0x4fgithub.com/metafates/mangal/where.Cache
mangal> ()
mangal> github.com/metafates/mangal/where.Cache ()
mangal>         {github.com/metafates/mangal/where/where.go:88 +0xaa
mangal> github.com/metafates/mangal/where.Queries()
mangal> 0xc000043500    github.com/metafates/mangal/where/where.go, :0x1f55} +)
mangal> 0x13
mangal> github.com/metafates/mangal/where/where.go:github.com/metafates/mangal/query.init18( +github.com/metafates/mangal/where/where.go)
mangal> :0x4f88
mangal>  +github.com/metafates/mangal/query/query.go0xaa:github.com/metafates/mangal/where.Cache16
mangal> ( +github.com/metafates/mangal/where.Queries)
mangal> 0x17(
mangal> )
mangal> github.com/metafates/mangal/where/where.go      :github.com/metafates/mangal/where/where.go88: +550xaa +
mangal> 0x13github.com/metafates/mangal/where.Queries
mangal> ()
mangal> github.com/metafates/mangal/query.init  (github.com/metafates/mangal/where/where.go)
mangal> :       55github.com/metafates/mangal/query/query.go +:0x1316
mangal>  +github.com/metafates/mangal/query.init0x17(
mangal> )
mangal>         github.com/metafates/mangal/query/query.go:16 +0x17
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.0, NixOS, 24.11 (Vicuna), 24.11.20240716.9355fa8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix but for lesbians) 2.91.0-devpre20240717_6856720
System type: x86_64-linux
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/isabel/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/isabel/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/isabel/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/isabel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/isabel/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cjw4phhd13ql3pn5bjgqn6032z6m8c3x-lix-2.91.0-devpre20240717_6856720/share`
 - nixpkgs: `/nix/store/77ijmdbv96rhqj2sr7aq0i5q8p16ii0d-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328283
