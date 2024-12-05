From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneanime: init at 1.3.6
Date: Thu, 05 Dec 2024 12:14:35 +0000
Message-ID: <361485.c2520155170@nixpkgs.nixlore.dev>
In-Reply-To: <361485@nixpkgs.nixlore.dev>
References: <361485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361485#issuecomment-2520155170
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It crashes when I try to play any video:
```
[ERROR:flutter/runtime/dart_vm_initializer.cc(41)] Unhandled Exception: org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable
*** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
pid: 863488, tid: 129005386729152, name io.flutter.ui
os: linux arch: x64 comp: no sim: no
build_id: '7d7673e290510686350d63b3ca15d301'
isolate_dso_base: 755468600000, vm_dso_base: 755468600000
isolate_instructions: 75546883ae40, vm_instructions: 755468834000
    #00 abs 0000755468c7d500 virt 000000000067d500 _kDartIsolateSnapshotInstructions+0x4426c0
<asynchronous suspension>
    #01 abs 0000755468c7d138 virt 000000000067d138 _kDartIsolateSnapshotInstructions+0x4422f8
<asynchronous suspension>
    #02 abs 0000755468bad550 virt 00000000005ad550 _kDartIsolateSnapshotInstructions+0x372710
<asynchronous suspension>
    #03 abs 0000755468c7cea7 virt 000000000067cea7 _kDartIsolateSnapshotInstructions+0x442067
<asynchronous suspension>

flutter: VideoURL初始化完成
Segmentation fault (core dumped)
```
