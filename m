From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librashader: 0.6.2 -> 0.8.1
Date: Wed, 11 Jun 2025 14:17:14 +0000
Message-ID: <414940.c2963023000@nixpkgs.nixlore.dev>
In-Reply-To: <414940@nixpkgs.nixlore.dev>
References: <414940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414940#issuecomment-2963023000
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414940`
Commit: `8e207e841a5133d30ad0527ce85c4540786f18e1`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ares

  :white_check_mark: 1 package built:

- librashader

---

Error logs: `aarch64-darwin`

ares
<pre>      |                                ^
In file included from /tmp/nix-build-ares-144.drv-0/source/hiro/hiro.mm:1:
In file included from /tmp/nix-build-ares-144.drv-0/source/hiro/hiro.cpp:5:
In file included from /tmp/nix-build-ares-144.drv-0/source/hiro/core/core.cpp:23:
In file included from /tmp/nix-build-ares-144.drv-0/source/hiro/core/../cocoa/platform.cpp:39:
/tmp/nix-build-ares-144.drv-0/source/hiro/core/../cocoa/widget/hex-edit.cpp:110:4: warning: local declaration of 'tableView' hides instance variable [-Wshadow-ivar]
  110 |   [tableView reloadData];
      |    ^
In file included from /tmp/nix-build-ares-144.drv-0/source/hiro/hiro.mm:1:
In file included from /tmp/nix-build-ares-144.drv-0/source/hiro/hiro.cpp:5:
In file included from /tmp/nix-build-ares-144.drv-0/source/hiro/core/core.cpp:23:
In file included from /tmp/nix-build-ares-144.drv-0/source/hiro/core/../cocoa/platform.cpp:58:
/tmp/nix-build-ares-144.drv-0/source/hiro/core/../cocoa/widget/viewport.cpp:64:69: warning: 'NSFilenamesPboardType' is deprecated: first deprecated in macOS 10.14 - Create multiple pasteboard items with NSPasteboardTypeFileURL or kUTTypeFileURL instead [-Wdeprecated-declarations]
   64 |     [cocoaViewport registerForDraggedTypes:[NSArray arrayWithObject:NSFilenamesPboardType]];
      |                                                                     ^
/nix/store/p9kkihbhakgw209d02xq24vw5z8ff8bc-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h:312:32: note: 'NSFilenamesPboardType' has been explicitly marked deprecated here
  312 | APPKIT_EXTERN NSPasteboardType NSFilenamesPboardType API_DEPRECATED("Create multiple pasteboard items with NSPasteboardTypeFileURL or kUTTypeFileURL instead", macos(10.0,10.14));
      |                                ^
7 warnings generated.
ninja: build stopped: subcommand failed.</pre>
