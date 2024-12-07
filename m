From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pilipalax: init at 1.0.22-beta.12+174
Date: Sat, 07 Dec 2024 13:08:18 +0000
Message-ID: <360265.c2525108234@nixpkgs.nixlore.dev>
In-Reply-To: <360265@nixpkgs.nixlore.dev>
References: <360265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360265#issuecomment-2525108234
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(pilipala:496848): Atk-CRITICAL **: 21:06:58.043: atk_socket_embed: assertion 'plug_id != NULL' failed
package:media_kit_libs_linux registered.
[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: MissingPlatformDirectoryException(Unable to get application documents directory)
*** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
pid: 496848, tid: 132765691414208, name io.flutter.ui
os: linux arch: x64 comp: no sim: no
build_id: '7d7673e26a0ff186350d63b3627b3b7f'
isolate_dso_base: 78c010200000, vm_dso_base: 78c010200000
isolate_instructions: 78c01062ee40, vm_instructions: 78c010628000
    #00 abs 000078c010d018de virt 0000000000b018de _kDartIsolateSnapshotInstructions+0x6d2a9e
<asynchronous suspension>
    #01 abs 000078c010dc2eff virt 0000000000bc2eff _kDartIsolateSnapshotInstructions+0x7940bf
<asynchronous suspension>
    #02 abs 000078c010dc1ea7 virt 0000000000bc1ea7 _kDartIsolateSnapshotInstructions+0x793067
<asynchronous suspension>
    #03 abs 000078c010dbc65c virt 0000000000bbc65c _kDartIsolateSnapshotInstructions+0x78d81c
<asynchronous suspension>
```
