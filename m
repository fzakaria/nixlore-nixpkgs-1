From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: telegram-desktop on darwin
Date: Wed, 16 Oct 2024 21:53:46 +0000
Message-ID: <349148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349148
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build telegram-desktop on Darwin.

### Build log
```
[37/1424] Building OBJCXX object Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/mac/base_custom_app_icon_mac.mm.o
FAILED: Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/mac/base_custom_app_icon_mac.mm.o 
/nix/store/22a6p8311lg3z4ksrjbj018i7z3vgkva-clang-wrapper-16.0.6/bin/clang++ -DDESKTOP_APP_DISABLE_X11_INTEGRATION -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_DEPRECATED_WARNINGS_SINCE=0x051500 -DQT_GUI_LIB -DQT_NETWORK_
LIB -DQT_NO_CAST_FROM_BYTEARRAY -DQT_NO_DEBUG -DQT_NO_KEYWORDS -DQT_OPENGLWIDGETS_LIB -DQT_OPENGL_LIB -DQT_SVG_LIB -DQT_WIDGETS_LIB -I/private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_bas
e -I/private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_rpl -I/private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_crl -isystem /private/tmp/nix-build-telegram-desktop-5.
6.3.drv-1/source/Telegram/ThirdParty/GSL/include -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtCore.framework/Headers -iframework /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.
8.0/lib -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/mkspecs/macx-clang -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtCore.framework/Versions/A/Headers/6.8.0 -isy
stem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtCore.framework/Versions/A/Headers/6.8.0/QtCore -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtGui.framework/Headers 
-isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtGui.framework/Versions/A/Headers/6.8.0 -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtGui.framework/Versions/A/H
eaders/6.8.0/QtGui -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtOpenGL.framework/Headers -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtWidgets.framework/Hea
ders -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtWidgets.framework/Versions/A/Headers/6.8.0 -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtWidgets.framework
/Versions/A/Headers/6.8.0/QtWidgets -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtOpenGLWidgets.framework/Headers -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib
/QtNetwork.framework/Headers -isystem /nix/store/whqdv6b5zz2nmmh8pwvhhmdnwj3kpgfz-qtsvg-6.8.0/lib/QtSvg.framework/Headers -iframework /nix/store/whqdv6b5zz2nmmh8pwvhhmdnwj3kpgfz-qtsvg-6.8.0/lib -isystem /nix/s
tore/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtDBus.framework/Headers -isystem /nix/store/z6zdscx265yc4fmczlqndzn9aaf1ncki-tl-expected-1.1.0/share -x objective-c++ -O3 -DNDEBUG -std=gnu++20 -pipe -Wa
ll -Wextra -fPIE -fobjc-weak -fvisibility-inlines-hidden -fvisibility=hidden -Wno-unused-variable -Wno-unused-parameter -Wno-unused-function -Wno-switch -Wno-comment -Wno-missing-field-initializers -Wno-sign-c
ompare -Wno-unknown-attributes -Wno-pragma-system-header-outside-header -Wno-shorten-64-to-32 -Winvalid-pch -Xclang -include-pch -Xclang /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/build/Telegram/lib_ba
se/CMakeFiles/lib_base.dir/cmake_pch.objcxx.hxx.pch -Xclang -include -Xclang /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/build/Telegram/lib_base/CMakeFiles/lib_base.dir/cmake_pch.objcxx.hxx -MD -MT Tele
gram/lib_base/CMakeFiles/lib_base.dir/base/platform/mac/base_custom_app_icon_mac.mm.o -MF Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/mac/base_custom_app_icon_mac.mm.o.d -o Telegram/lib_base/CMakeF
iles/lib_base.dir/base/platform/mac/base_custom_app_icon_mac.mm.o -c /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_custom_app_icon_mac.mm
In file included from /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_custom_app_icon_mac.mm:10:
In file included from /private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_utilities_mac.h:10:
In file included from /nix/store/wjpfjap573f8kzc0r7ffabkbj74kmqhz-apple-framework-Cocoa-11.0.0/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/7kj149havj296c9p03m1v069vyxikmjp-apple-framework-Foundation-12.3/Library/Frameworks/Foundation.framework/Headers/Foundation.h:91:
In file included from /nix/store/7kj149havj296c9p03m1v069vyxikmjp-apple-framework-Foundation-12.3/Library/Frameworks/Foundation.framework/Headers/NSURLError.h:15:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h:23:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AE.h:20:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/CarbonCore.h:87:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Components.h:26:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Files.h:56:
In file included from /nix/store/hs86pjkahbd3vcly21v1ivi3n8gqcivb-apple-framework-DiskArbitration-12.3/Library/Frameworks/DiskArbitration.framework/Headers/DADisk.h:28:
In file included from /nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h:49:
/nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOTypes.h:81:49: error: expected ';' after top level declarator
typedef mach_vm_address_t       IOVirtualAddress __kernel_ptr_semantics;
                                                ^
In file included from /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_custom_app_icon_mac.mm:10:
In file included from /private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_utilities_mac.h:10:
In file included from /nix/store/wjpfjap573f8kzc0r7ffabkbj74kmqhz-apple-framework-Cocoa-11.0.0/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/7kj149havj296c9p03m1v069vyxikmjp-apple-framework-Foundation-12.3/Library/Frameworks/Foundation.framework/Headers/Foundation.h:91:
In file included from /nix/store/7kj149havj296c9p03m1v069vyxikmjp-apple-framework-Foundation-12.3/Library/Frameworks/Foundation.framework/Headers/NSURLError.h:15:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h:23:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AE.h:20:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/CarbonCore.h:87:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Components.h:26:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Files.h:56:
In file included from /nix/store/hs86pjkahbd3vcly21v1ivi3n8gqcivb-apple-framework-DiskArbitration-12.3/Library/Frameworks/DiskArbitration.framework/Headers/DADisk.h:28:
In file included from /nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h:52:
/nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/OSMessageNotification.h:120:53: error: expected ';' after top level declarator
typedef natural_t OSAsyncReference[kOSAsyncRefCount] __kernel_ptr_semantics;
                                                    ^
2 errors generated.
[38/1424] Building CXX object Telegram/codegen/codegen/emoji/CMakeFiles/codegen_emoji.dir/replaces.cpp.o
[39/1424] Building OBJCXX object Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/mac/base_global_shortcuts_mac.mm.o
FAILED: Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/mac/base_global_shortcuts_mac.mm.o 
/nix/store/22a6p8311lg3z4ksrjbj018i7z3vgkva-clang-wrapper-16.0.6/bin/clang++ -DDESKTOP_APP_DISABLE_X11_INTEGRATION -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_DEPRECATED_WARNINGS_SINCE=0x051500 -DQT_GUI_LIB -DQT_NETWORK_
LIB -DQT_NO_CAST_FROM_BYTEARRAY -DQT_NO_DEBUG -DQT_NO_KEYWORDS -DQT_OPENGLWIDGETS_LIB -DQT_OPENGL_LIB -DQT_SVG_LIB -DQT_WIDGETS_LIB -I/private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_bas
e -I/private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_rpl -I/private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_crl -isystem /private/tmp/nix-build-telegram-desktop-5.
6.3.drv-1/source/Telegram/ThirdParty/GSL/include -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtCore.framework/Headers -iframework /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.
8.0/lib -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/mkspecs/macx-clang -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtCore.framework/Versions/A/Headers/6.8.0 -isy
stem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtCore.framework/Versions/A/Headers/6.8.0/QtCore -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtGui.framework/Headers 
-isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtGui.framework/Versions/A/Headers/6.8.0 -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtGui.framework/Versions/A/H
eaders/6.8.0/QtGui -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtOpenGL.framework/Headers -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtWidgets.framework/Hea
ders -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtWidgets.framework/Versions/A/Headers/6.8.0 -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtWidgets.framework
/Versions/A/Headers/6.8.0/QtWidgets -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtOpenGLWidgets.framework/Headers -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib
/QtNetwork.framework/Headers -isystem /nix/store/whqdv6b5zz2nmmh8pwvhhmdnwj3kpgfz-qtsvg-6.8.0/lib/QtSvg.framework/Headers -iframework /nix/store/whqdv6b5zz2nmmh8pwvhhmdnwj3kpgfz-qtsvg-6.8.0/lib -isystem /nix/s
tore/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtDBus.framework/Headers -isystem /nix/store/z6zdscx265yc4fmczlqndzn9aaf1ncki-tl-expected-1.1.0/share -x objective-c++ -O3 -DNDEBUG -std=gnu++20 -pipe -Wa
ll -Wextra -fPIE -fobjc-weak -fvisibility-inlines-hidden -fvisibility=hidden -Wno-unused-variable -Wno-unused-parameter -Wno-unused-function -Wno-switch -Wno-comment -Wno-missing-field-initializers -Wno-sign-c
ompare -Wno-unknown-attributes -Wno-pragma-system-header-outside-header -Wno-shorten-64-to-32 -Winvalid-pch -Xclang -include-pch -Xclang /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/build/Telegram/lib_ba
se/CMakeFiles/lib_base.dir/cmake_pch.objcxx.hxx.pch -Xclang -include -Xclang /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/build/Telegram/lib_base/CMakeFiles/lib_base.dir/cmake_pch.objcxx.hxx -MD -MT Tele
gram/lib_base/CMakeFiles/lib_base.dir/base/platform/mac/base_global_shortcuts_mac.mm.o -MF Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/mac/base_global_shortcuts_mac.mm.o.d -o Telegram/lib_base/CMak
eFiles/lib_base.dir/base/platform/mac/base_global_shortcuts_mac.mm.o -c /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_global_shortcuts_mac.mm
In file included from /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_global_shortcuts_mac.mm:9:
In file included from /private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_utilities_mac.h:10:
In file included from /nix/store/wjpfjap573f8kzc0r7ffabkbj74kmqhz-apple-framework-Cocoa-11.0.0/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/7kj149havj296c9p03m1v069vyxikmjp-apple-framework-Foundation-12.3/Library/Frameworks/Foundation.framework/Headers/Foundation.h:91:
In file included from /nix/store/7kj149havj296c9p03m1v069vyxikmjp-apple-framework-Foundation-12.3/Library/Frameworks/Foundation.framework/Headers/NSURLError.h:15:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h:23:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AE.h:20:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/CarbonCore.h:87:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Components.h:26:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Files.h:56:
In file included from /nix/store/hs86pjkahbd3vcly21v1ivi3n8gqcivb-apple-framework-DiskArbitration-12.3/Library/Frameworks/DiskArbitration.framework/Headers/DADisk.h:28:
In file included from /nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h:49:
/nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOTypes.h:81:49: error: expected ';' after top level declarator
typedef mach_vm_address_t       IOVirtualAddress __kernel_ptr_semantics;
                                                ^
In file included from /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_global_shortcuts_mac.mm:9:
In file included from /private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_utilities_mac.h:10:
In file included from /nix/store/wjpfjap573f8kzc0r7ffabkbj74kmqhz-apple-framework-Cocoa-11.0.0/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/7kj149havj296c9p03m1v069vyxikmjp-apple-framework-Foundation-12.3/Library/Frameworks/Foundation.framework/Headers/Foundation.h:91:
In file included from /nix/store/7kj149havj296c9p03m1v069vyxikmjp-apple-framework-Foundation-12.3/Library/Frameworks/Foundation.framework/Headers/NSURLError.h:15:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h:23:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AE.h:20:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/CarbonCore.h:87:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Components.h:26:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Files.h:56:
In file included from /nix/store/hs86pjkahbd3vcly21v1ivi3n8gqcivb-apple-framework-DiskArbitration-12.3/Library/Frameworks/DiskArbitration.framework/Headers/DADisk.h:28:
In file included from /nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h:52:
/nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/OSMessageNotification.h:120:53: error: expected ';' after top level declarator
typedef natural_t OSAsyncReference[kOSAsyncRefCount] __kernel_ptr_semantics;
                                                    ^
2 errors generated.
[40/1424] Building OBJCXX object Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/mac/base_info_mac.mm.o
FAILED: Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/mac/base_info_mac.mm.o 
/nix/store/22a6p8311lg3z4ksrjbj018i7z3vgkva-clang-wrapper-16.0.6/bin/clang++ -DDESKTOP_APP_DISABLE_X11_INTEGRATION -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_DEPRECATED_WARNINGS_SINCE=0x051500 -DQT_GUI_LIB -DQT_NETWORK_
LIB -DQT_NO_CAST_FROM_BYTEARRAY -DQT_NO_DEBUG -DQT_NO_KEYWORDS -DQT_OPENGLWIDGETS_LIB -DQT_OPENGL_LIB -DQT_SVG_LIB -DQT_WIDGETS_LIB -I/private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_bas
e -I/private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_rpl -I/private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_crl -isystem /private/tmp/nix-build-telegram-desktop-5.
6.3.drv-1/source/Telegram/ThirdParty/GSL/include -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtCore.framework/Headers -iframework /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.
8.0/lib -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/mkspecs/macx-clang -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtCore.framework/Versions/A/Headers/6.8.0 -isy
stem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtCore.framework/Versions/A/Headers/6.8.0/QtCore -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtGui.framework/Headers 
-isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtGui.framework/Versions/A/Headers/6.8.0 -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtGui.framework/Versions/A/H
eaders/6.8.0/QtGui -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtOpenGL.framework/Headers -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtWidgets.framework/Hea
ders -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtWidgets.framework/Versions/A/Headers/6.8.0 -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtWidgets.framework
/Versions/A/Headers/6.8.0/QtWidgets -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtOpenGLWidgets.framework/Headers -isystem /nix/store/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib
/QtNetwork.framework/Headers -isystem /nix/store/whqdv6b5zz2nmmh8pwvhhmdnwj3kpgfz-qtsvg-6.8.0/lib/QtSvg.framework/Headers -iframework /nix/store/whqdv6b5zz2nmmh8pwvhhmdnwj3kpgfz-qtsvg-6.8.0/lib -isystem /nix/s
tore/6x6fn0pvyyjc5q9snj22l1rwq1d2najj-qtbase-6.8.0/lib/QtDBus.framework/Headers -isystem /nix/store/z6zdscx265yc4fmczlqndzn9aaf1ncki-tl-expected-1.1.0/share -x objective-c++ -O3 -DNDEBUG -std=gnu++20 -pipe -Wa
ll -Wextra -fPIE -fobjc-weak -fvisibility-inlines-hidden -fvisibility=hidden -Wno-unused-variable -Wno-unused-parameter -Wno-unused-function -Wno-switch -Wno-comment -Wno-missing-field-initializers -Wno-sign-c
ompare -Wno-unknown-attributes -Wno-pragma-system-header-outside-header -Wno-shorten-64-to-32 -Winvalid-pch -Xclang -include-pch -Xclang /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/build/Telegram/lib_ba
se/CMakeFiles/lib_base.dir/cmake_pch.objcxx.hxx.pch -Xclang -include -Xclang /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/build/Telegram/lib_base/CMakeFiles/lib_base.dir/cmake_pch.objcxx.hxx -MD -MT Tele
gram/lib_base/CMakeFiles/lib_base.dir/base/platform/mac/base_info_mac.mm.o -MF Telegram/lib_base/CMakeFiles/lib_base.dir/base/platform/mac/base_info_mac.mm.o.d -o Telegram/lib_base/CMakeFiles/lib_base.dir/base
/platform/mac/base_info_mac.mm.o -c /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_info_mac.mm
In file included from /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_info_mac.mm:12:
In file included from /private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_utilities_mac.h:10:
In file included from /nix/store/wjpfjap573f8kzc0r7ffabkbj74kmqhz-apple-framework-Cocoa-11.0.0/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/7kj149havj296c9p03m1v069vyxikmjp-apple-framework-Foundation-12.3/Library/Frameworks/Foundation.framework/Headers/Foundation.h:91:
In file included from /nix/store/7kj149havj296c9p03m1v069vyxikmjp-apple-framework-Foundation-12.3/Library/Frameworks/Foundation.framework/Headers/NSURLError.h:15:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h:23:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AE.h:20:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/CarbonCore.h:87:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Components.h:26:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Files.h:56:
In file included from /nix/store/hs86pjkahbd3vcly21v1ivi3n8gqcivb-apple-framework-DiskArbitration-12.3/Library/Frameworks/DiskArbitration.framework/Headers/DADisk.h:28:
In file included from /nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h:49:
/nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOTypes.h:81:49: error: expected ';' after top level declarator
typedef mach_vm_address_t       IOVirtualAddress __kernel_ptr_semantics;
                                                ^
In file included from /tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_info_mac.mm:12:
In file included from /private/tmp/nix-build-telegram-desktop-5.6.3.drv-1/source/Telegram/lib_base/base/platform/mac/base_utilities_mac.h:10:
In file included from /nix/store/wjpfjap573f8kzc0r7ffabkbj74kmqhz-apple-framework-Cocoa-11.0.0/Library/Frameworks/Cocoa.framework/Headers/Cocoa.h:12:
In file included from /nix/store/7kj149havj296c9p03m1v069vyxikmjp-apple-framework-Foundation-12.3/Library/Frameworks/Foundation.framework/Headers/Foundation.h:91:
In file included from /nix/store/7kj149havj296c9p03m1v069vyxikmjp-apple-framework-Foundation-12.3/Library/Frameworks/Foundation.framework/Headers/NSURLError.h:15:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Headers/CoreServices.h:23:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/AE.framework/Headers/AE.h:20:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/CarbonCore.h:87:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Components.h:26:
In file included from /nix/store/1mjlxyls38jyvk70pmziplxqqlaly6in-apple-framework-CoreServices-12.3/Library/Frameworks/CoreServices.framework/Frameworks/CarbonCore.framework/Headers/Files.h:56:
In file included from /nix/store/hs86pjkahbd3vcly21v1ivi3n8gqcivb-apple-framework-DiskArbitration-12.3/Library/Frameworks/DiskArbitration.framework/Headers/DADisk.h:28:
In file included from /nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/IOKitLib.h:52:
/nix/store/8hlj5zsx64mfj4l3889n94wdadp9s7fm-apple-framework-IOKit-12.3/Library/Frameworks/IOKit.framework/Headers/OSMessageNotification.h:120:53: error: expected ';' after top level declarator
typedef natural_t OSAsyncReference[kOSAsyncRefCount] __kernel_ptr_semantics;
                                                    ^
2 errors generated.
[41/1424] Building CXX object Telegram/codegen/codegen/emoji/CMakeFiles/codegen_emoji.dir/data_old.cpp.o
[42/1424] Building CXX object Telegram/codegen/codegen/style/CMakeFiles/codegen_style.dir/generator.cpp.o
[43/1424] Building CXX object Telegram/codegen/codegen/style/CMakeFiles/codegen_style.dir/parsed_file.cpp.o
ninja: build stopped: subcommand failed.
```
### Additional context

This started happening lately on nixpkgs-unstable after staging was merged there. I've then checked on master and the failure is the same. ~~I suspect it's related to the new Apple SDK that was part of staging merge.~~ UPD: I am not actually sure the new SDK is in master / unstable yet, probably something else broke it?

### Notify maintainers

@nickcao

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/mln6wr5z539qgldmsm4j1k8k0dm19yvz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349148
