From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluffychat: 1.26.1 -> 1.27.0
Date: Sat, 14 Jun 2025 13:39:50 +0000
Message-ID: <416687.c2972769391@nixpkgs.nixlore.dev>
In-Reply-To: <416687@nixpkgs.nixlore.dev>
References: <416687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416687#issuecomment-2972769391
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like we cannot login when starting from a terminal. Idk which env variable caused this. Also present in earlier versions.
>
> ```
> (fluffychat:570542): Gdk-WARNING **: 21:28:35.070: Server is missing xdg_foreign support
> [ERROR:flutter/runtime/dart_vm_initializer.cc(40)] Unhandled Exception: PlatformException(CANCELED, User canceled login, null, null)
> *** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
> pid: 570542, tid: 130871753848512, name io.flutter.ui
> os: linux arch: x64 comp: no sim: no
> build_id: '1e65b9bae0d642906b32152479bd6e4a'
> isolate_dso_base: 7706b4696000, vm_dso_base: 7706b4696000
> isolate_instructions: 7706b4e5ce40, vm_instructions: 7706b4e56000
>     #00 abs 00007706b57ddd2d virt 0000000001147d2d _kDartIsolateSnapshotInstructions+0x980eed
> <asynchronous suspension>
>     #01 abs 00007706b57b9866 virt 0000000001123866 _kDartIsolateSnapshotInstructions+0x95ca26
> <asynchronous suspension>
> ```
>
> The browser says "unable to connect to localhost:3001" after authentication.

which de are you using and does it use wayland? are xdg portals enabled?

xdg_foreign is a wayland protocol
