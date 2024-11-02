From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add a checkPhase in the wrapper
Date: Sat, 02 Nov 2024 16:26:16 +0000
Message-ID: <352727.c2453039432@nixpkgs.nixlore.dev>
In-Reply-To: <352727@nixpkgs.nixlore.dev>
References: <352727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352727#issuecomment-2453039432
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 352727`

---
### `x86_64-darwin`

  :white_check_mark: 5 packages built:

- gnvim
- lunarvim
- neovim-qt
- nvimpager
- vim-startuptime

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- neovide

  :white_check_mark: 5 packages built:

- gnvim
- lunarvim
- neovim-qt
- nvimpager
- vim-startuptime

Neovide is broken on master already.
```bash
[183/1513] link libjpeg.a
┃        >   FAILED: libjpeg.a
┃        >   libtool -static -o libjpeg.a -no_warning_for_no_symbols obj/third_party/externals/libjpeg-turbo/libjpeg.jaricom.o obj/third_party/externals/libjpeg-turbo/libjpeg.jcapimi…
┃        >   /bin/sh: libtool: command not found
┃        >   [184/1513] compile ../../../../../../../../../../../nix/store/myxqsdsyb1571wmgh455cjlhlmwjyis2-source/third_party/externals/harfbuzz/src/hb-subset-cff-common.cc
┃        >   [185/1513] compile ../../../../../../../../../../../nix/store/myxqsdsyb1571wmgh455cjlhlmwjyis2-source/third_party/externals/harfbuzz/src/hb-ucd.cc
┃        >   [186/1513] compile ../../../../../../../../../../../nix/store/myxqsdsyb1571wmgh455cjlhlmwjyis2-source/third_party/externals/harfbuzz/src/hb-ot-shaper-arabic.cc
┃        >   [187/1513] compile ../../../../../../../../../../../nix/store/myxqsdsyb1571wmgh455cjlhlmwjyis2-source/third_party/externals/harfbuzz/src/hb-unicode.cc
┃        >   [188/1513] compile ../../../../../../../../../../../nix/store/myxqsdsyb1571wmgh455cjlhlmwjyis2-source/third_party/externals/harfbuzz/src/hb-static.cc
┃        >   [189/1513] compile ../../../../../../../../../../../nix/store/myxqsdsyb1571wmgh455cjlhlmwjyis2-source/third_party/externals/harfbuzz/src/hb-subset-repacker.cc
┃        >   [190/1513] compile ../../../../../../../../../../../nix/store/myxqsdsyb1571wmgh455cjlhlmwjyis2-source/third_party/externals/harfbuzz/src/hb-subset-cff2.cc
┃        >   [191/1513] compile ../../../../../../../../../../../nix/store/myxqsdsyb1571wmgh455cjlhlmwjyis2-source/third_party/externals/harfbuzz/src/hb-subset-cff1.cc
┃        >   [192/1513] compile ../../../../../../../../../../../nix/store/myxqsdsyb1571wmgh455cjlhlmwjyis2-source/third_party/externals/harfbuzz/src/hb-ot-layout.cc
┃        >   [193/1513] compile ../../../../../../../../../../../nix/store/myxqsdsyb1571wmgh455cjlhlmwjyis2-source/third_party/externals/harfbuzz/src/hb-subset-plan.cc
┃        >   [194/1513] compile ../../../../../../../../../../../nix/store/myxqsdsyb1571wmgh455cjlhlmwjyis2-source/third_party/externals/harfbuzz/src/hb-subset.cc
┃        >   ninja: build stopped: subcommand failed.
```
