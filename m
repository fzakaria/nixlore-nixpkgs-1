From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: 25.1.5 -> 25.1.6
Date: Wed, 29 Jan 2025 17:18:17 +0000
Message-ID: <377623.c2622292676@nixpkgs.nixlore.dev>
In-Reply-To: <377623@nixpkgs.nixlore.dev>
References: <377623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377623#issuecomment-2622292676
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs for darwin:
```
-- Installing: /nix/store/8x7hv75jiapg6hf9m9s02mgk3fn09rh6-qownnotes-25.1.6/share/qt6/translations/QOwnNotes_mk.qm
-- Installing: /nix/store/8x7hv75jiapg6hf9m9s02mgk3fn09rh6-qownnotes-25.1.6/share/qt6/translations/QOwnNotes_ko.qm
-- Installing: /nix/store/8x7hv75jiapg6hf9m9s02mgk3fn09rh6-qownnotes-25.1.6/share/qt6/translations/QOwnNotes_et.qm
*** Terminating app due to uncaught exception 'NSInternalInconsistencyException', reason: 'Critical error: required built-in appearance SystemAppearance not found'
*** First throw call stack:
(
        0   CoreFoundation                      0x00000001897fae80 __exceptionPreprocess + 176
        1   libobjc.A.dylib                     0x00000001892e2cd8 objc_exception_throw + 88
        2   CoreFoundation                      0x00000001897fad70 +[NSException exceptionWithName:reason:userInfo:] + 0
        3   AppKit                              0x000000018d2cd244 __33+[NSAppearance _initializeCoreUI]_block_invoke + 88
        4   libdispatch.dylib                   0x00000001894ed5b4 _dispatch_client_callout + 20
        5   libdispatch.dylib                   0x00000001894eee00 _dispatch_once_callout + 32
        6   AppKit                              0x000000018d2eddd4 +[NSAppearance _aquaAppearance] + 60
        7   AppKit                              0x000000018d2cc9b0 +[NSAppearance appearanceNamed:] + 32
        8   AppKit                              0x000000018d2edce0 -[NSDynamicSystemColor recacheColor] + 224
        9   AppKit                              0x000000018d2edaa8 -[NSDynamicSystemColor initWithSelector:tintedWithColor:] + 120
        10  AppKit                              0x000000018d331b40 +[NSColor controlTextColor] + 68
        11  libqcocoa.dylib                     0x00000001075ed660 _GLOBAL__sub_I_qcocoatheme.mm + 44
        12  dyld                                0x000000018933793c ___ZNK5dyld46Loader25findAndRunAllInitializersERNS_12RuntimeStateE_block_invoke + 592
        13  dyld                                0x0000000189375c40 ___ZNK5dyld313MachOAnalyzer18forEachInitializerER11DiagnosticsRKNS0_15VMAddrConverterEU13block_pointerFvjEPKv_block_invoke.209 + 340
        14  dyld                                0x00000001893693a8 ___ZNK5dyld39MachOFile14forEachSectionEU13block_pointerFvRKNS0_11SectionInfoEbRbE_block_invoke + 496
        15  dyld                                0x000000018931c2dc _ZNK5dyld39MachOFile18forEachLoadCommandER11DiagnosticsU13block_pointerFvPK12load_commandRbE + 300
        16  dyld                                0x000000018936833c _ZNK5dyld39MachOFile14forEachSectionEU13block_pointerFvRKNS0_11SectionInfoEbRbE + 192
        17  dyld                                0x0000000189375754 _ZNK5dyld313MachOAnalyzer18forEachInitializerER11DiagnosticsRKNS0_15VMAddrConverterEU13block_pointerFvjEPKv + 516
        18  dyld                                0x0000000189337660 _ZNK5dyld46Loader25findAndRunAllInitializersERNS_12RuntimeStateE + 176
        19  dyld                                0x000000018933ec3c _ZNK5dyld416JustInTimeLoader15runInitializersERNS_12RuntimeStateE + 36
        20  dyld                                0x0000000189337d1c _ZNK5dyld46Loader23runInitializersBottomUpERNS_12RuntimeStateERN5dyld35ArrayIPKS0_EES8_ + 312
        21  dyld                                0x000000018933c00c _ZZNK5dyld46Loader38runInitializersBottomUpPlusUpwardLinksERNS_12RuntimeStateEENK3$_0clEv + 180
        22  dyld                                0x0000000189337f0c _ZNK5dyld46Loader38runInitializersBottomUpPlusUpwardLinksERNS_12RuntimeStateE + 412
        23  dyld                                0x000000018935011c _ZN5dyld44APIs11dlopen_fromEPKciPv + 2432
        24  QtCore                              0x000000010556def8 _ZN15QLibraryPrivate8load_sysEv + 2044
        25  QtCore                              0x00000001055691dc _ZN15QLibraryPrivate4loadEv + 144
        26  QtCore                              0x0000000105568e4c _ZN15QLibraryPrivate10loadPluginEv + 92
        27  QtCore                              0x0000000105568cfc _ZN15QLibraryPrivate14pluginInstanceEv + 144
        28  QtCore                              0x0000000105350008 _ZNK14QFactoryLoader8instanceEi + 124
        29  QtGui                               0x0000000105bf92f0 _ZN27QPlatformIntegrationFactory6createERK7QStringRK5QListIS0_ERiPPcS2_ + 148
        30  QtGui                               0x0000000105bbef18 _ZL13init_platformRK7QStringS1_S1_RiPPc + 1748
        31  QtGui                               0x0000000105bbe68c _ZN22QGuiApplicationPrivate25createPlatformIntegrationEv + 1452
        32  QtGui                               0x0000000105bc08a4 _ZN22QGuiApplicationPrivate21createEventDispatcherEv + 36
        33  QtCore                              0x00000001052d0078 _ZN23QCoreApplicationPrivate4initEv + 1572
        34  QtGui                               0x0000000105bba4b8 _ZN22QGuiApplicationPrivate4initEv + 76
        35  QtWidgets                           0x0000000104ae1e14 _ZN19QApplicationPrivate4initEv + 68
        36  QtWidgets                           0x0000000104ae2024 _ZN12QApplicationC1ERiPPci + 140
        37  QOwnNotes                           0x0000000102eb7178 main + 4228
        38  dyld                                0x0000000189320274 start + 2840
)
*** Terminating app due to uncaught exception 'NSInternalInconsistencyException', reason: 'Critical error: required built-in appearance SystemAppearance not found'
*** First throw call stack:
(
        0   CoreFoundation                      0x00000001897fae80 __exceptionPreprocess + 176
        1   libobjc.A.dylib                     0x00000001892e2cd8 objc_exception_throw + 88
        2   CoreFoundation                      0x00000001897fad70 +[NSException exceptionWithName:reason:userInfo:] + 0
        3   AppKit                              0x000000018d2cd244 __33+[NSAppearance _initializeCoreUI]_block_invoke + 88
        4   libdispatch.dylib                   0x00000001894ed5b4 _dispatch_client_callout + 20
        5   libdispatch.dylib                   0x00000001894eee00 _dispatch_once_callout + 32
        6   AppKit                              0x000000018d2eddd4 +[NSAppearance _aquaAppearance] + 60
        7   AppKit                              0x000000018d2cc9b0 +[NSAppearance appearanceNamed:] + 32
        8   AppKit                              0x000000018d2edce0 -[NSDynamicSystemColor recacheColor] + 224
        9   AppKit                              0x000000018d2edaa8 -[NSDynamicSystemColor initWithSelector:tintedWithColor:] + 120
        10  AppKit                              0x000000018d331b40 +[NSColor controlTextColor] + 68
        11  libqcocoa.dylib                     0x0000000104ca9660 _GLOBAL__sub_I_qcocoatheme.mm + 44
        12  dyld                                0x000000018933793c ___ZNK5dyld46Loader25findAndRunAllInitializersERNS_12RuntimeStateE_block_invoke + 592
        13  dyld                                0x0000000189375c40 ___ZNK5dyld313MachOAnalyzer18forEachInitializerER11DiagnosticsRKNS0_15VMAddrConverterEU13block_pointerFvjEPKv_block_invoke.209 + 340
        14  dyld                                0x00000001893693a8 ___ZNK5dyld39MachOFile14forEachSectionEU13block_pointerFvRKNS0_11SectionInfoEbRbE_block_invoke + 496
        15  dyld                                0x000000018931c2dc _ZNK5dyld39MachOFile18forEachLoadCommandER11DiagnosticsU13block_pointerFvPK12load_commandRbE + 300
        16  dyld                                0x000000018936833c _ZNK5dyld39MachOFile14forEachSectionEU13block_pointerFvRKNS0_11SectionInfoEbRbE + 192
        17  dyld                                0x0000000189375754 _ZNK5dyld313MachOAnalyzer18forEachInitializerER11DiagnosticsRKNS0_15VMAddrConverterEU13block_pointerFvjEPKv + 516
        18  dyld                                0x0000000189337660 _ZNK5dyld46Loader25findAndRunAllInitializersERNS_12RuntimeStateE + 176
        19  dyld                                0x000000018933ec3c _ZNK5dyld416JustInTimeLoader15runInitializersERNS_12RuntimeStateE + 36
        20  dyld                                0x0000000189337d1c _ZNK5dyld46Loader23runInitializersBottomUpERNS_12RuntimeStateERN5dyld35ArrayIPKS0_EES8_ + 312
        21  dyld                                0x000000018933c00c _ZZNK5dyld46Loader38runInitializersBottomUpPlusUpwardLinksERNS_12RuntimeStateEENK3$_0clEv + 180
        22  dyld                                0x0000000189337f0c _ZNK5dyld46Loader38runInitializersBottomUpPlusUpwardLinksERNS_12RuntimeStateE + 412
        23  dyld                                0x000000018935011c _ZN5dyld44APIs11dlopen_fromEPKciPv + 2432
        24  QtCore                              0x0000000102d1def8 _ZN15QLibraryPrivate8load_sysEv + 2044
        25  QtCore                              0x0000000102d191dc _ZN15QLibraryPrivate4loadEv + 144
        26  QtCore                              0x0000000102d18e4c _ZN15QLibraryPrivate10loadPluginEv + 92
        27  QtCore                              0x0000000102d18cfc _ZN15QLibraryPrivate14pluginInstanceEv + 144
        28  QtCore                              0x0000000102b00008 _ZNK14QFactoryLoader8instanceEi + 124
        29  QtGui                               0x00000001033a92f0 _ZN27QPlatformIntegrationFactory6createERK7QStringRK5QListIS0_ERiPPcS2_ + 148
        30  QtGui                               0x000000010336ef18 _ZL13init_platformRK7QStringS1_S1_RiPPc + 1748
        31  QtGui                               0x000000010336e68c _ZN22QGuiApplicationPrivate25createPlatformIntegrationEv + 1452
        32  QtGui                               0x00000001033708a4 _ZN22QGuiApplicationPrivate21createEventDispatcherEv + 36
        33  QtCore                              0x0000000102a80078 _ZN23QCoreApplicationPrivate4initEv + 1572
        34  QtGui                               0x000000010336a4b8 _ZN22QGuiApplicationPrivate4initEv + 76
        35  QtWidgets                           0x0000000102291e14 _ZN19QApplicationPrivate4initEv + 68
        36  QtWidgets                           0x0000000102292024 _ZN12QApplicationC1ERiPPci + 140
        37  QOwnNotes                           0x000000010050b178 main + 4228
        38  dyld                                0x0000000189320274 start + 2840
)
libc++abi: terminating due to uncaught exception of type NSExceptionlibc++abi:
terminating due to uncaught exception of type NSException
installShellCompletion: installed shell completion file `/nix/store/8x7hv75jiapg6hf9m9s02mgk3fn09rh6-qownnotes-25.1.6/share/bash-completion/completions/qownnotes.bash' does not exist or has zero size
```
