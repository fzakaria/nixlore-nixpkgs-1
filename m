From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] swift: source darwin-sdk-setup.bash
Date: Wed, 01 Jan 2025 23:08:03 +0000
Message-ID: <368937.c2567175830@nixpkgs.nixlore.dev>
In-Reply-To: <368937@nixpkgs.nixlore.dev>
References: <368937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368937#issuecomment-2567175830
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368937`

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- deadbeef
- deadbeef-with-plugins
- ghidra-extensions.ghidraninja-ghidra-scripts
- protoc-gen-swift
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- swift (swiftPackages.swift)
- swiftPackages.Dispatch (swift-corelibs-libdispatch)
- swiftPackages.Dispatch.dev (swift-corelibs-libdispatch.dev)
- swiftPackages.Dispatch.man (swift-corelibs-libdispatch.man)
- swift-format (swiftPackages.swift-format)
- swift.man (swiftPackages.swift.man)
- swiftPackages.Foundation
- swiftPackages.Foundation.dev
- swiftPackages.XCTest
- swiftPackages.swift-docc
- swiftPackages.swift-driver
- swiftPackages.swift-unwrapped
- swiftPackages.swift-unwrapped.dev
- swiftPackages.swift-unwrapped.doc
- swiftPackages.swift-unwrapped.lib
- swiftPackages.swift-unwrapped.man
- swiftPackages.swiftNoSwiftDriver
- swiftPackages.swiftNoSwiftDriver.man
- swiftpm (swiftPackages.swiftpm)

---
### `x86_64-darwin`

  :fast_forward: 30 packages marked as broken and skipped:

- anilibria-winmaclinux
- anki
- anki.dist
- anki.doc
- anki.man
- deepin.dde-gsettings-schemas
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- haruna
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- ki
- ki.dist
- libsForQt5.tokodon
- mnemosyne
- mnemosyne.dist
- mpc-qt
- plasma5Packages.tokodon
- python311Packages.flet
- python311Packages.flet-runtime
- python311Packages.flet-runtime.dist
- python311Packages.flet.dist
- python312Packages.flet
- python312Packages.flet-runtime
- python312Packages.flet-runtime.dist
- python312Packages.flet.dist
- sublime-music
- sublime-music.dist
- ytui-music

  :x: 22 packages failed to build:

- dotnetCorePackages.dotnet_8.aspnetcore
- dotnetCorePackages.dotnet_8.aspnetcore.man
- dotnetCorePackages.dotnet_8.runtime
- dotnetCorePackages.dotnet_8.runtime.man
- dotnetCorePackages.dotnet_8.sdk
- dotnetCorePackages.dotnet_8.sdk.man
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.dotnet_9.aspnetcore
- dotnetCorePackages.dotnet_9.aspnetcore.man
- dotnetCorePackages.dotnet_9.runtime
- dotnetCorePackages.dotnet_9.runtime.man
- dotnetCorePackages.dotnet_9.sdk
- dotnetCorePackages.dotnet_9.sdk.man
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.man
- hydrus
- hydrus.doc
- jellyfin-media-player
- needle
- plex-media-player
- yafc-ce

  :white_check_mark: 54 packages built:

- ani-cli
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- darwin.openwith
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- ghidra-extensions.ghidraninja-ghidra-scripts
- gonic
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- invidtui
- klipperscreen
- mov-cli
- mov-cli.dist
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- pipe-viewer
- pipe-viewer.devdoc
- protoc-gen-swift
- python311Packages.mpv
- python311Packages.mpv.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- somafm-cli
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- subtitleedit
- supersonic
- swift (swiftPackages.swift)
- swift-format (swiftPackages.swift-format)
- swift.man (swiftPackages.swift.man)
- swiftPackages.XCTest
- swiftPackages.swift-docc
- swiftPackages.swift-driver
- swiftPackages.swift-unwrapped
- swiftPackages.swift-unwrapped.dev
- swiftPackages.swift-unwrapped.doc
- swiftPackages.swift-unwrapped.lib
- swiftPackages.swift-unwrapped.man
- swiftPackages.swiftNoSwiftDriver
- swiftPackages.swiftNoSwiftDriver.man
- swiftpm (swiftPackages.swiftpm)
- termusic
- tomato-c
- wtwitch
- xcodes
- youtube-tui
- ytfzf

---
### `aarch64-darwin`

  :fast_forward: 30 packages marked as broken and skipped:

- anilibria-winmaclinux
- anki
- anki.dist
- anki.doc
- anki.man
- deepin.dde-gsettings-schemas
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- haruna
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- ki
- ki.dist
- libsForQt5.tokodon
- mnemosyne
- mnemosyne.dist
- mpc-qt
- plasma5Packages.tokodon
- python311Packages.flet
- python311Packages.flet-runtime
- python311Packages.flet-runtime.dist
- python311Packages.flet.dist
- python312Packages.flet
- python312Packages.flet-runtime
- python312Packages.flet-runtime.dist
- python312Packages.flet.dist
- sublime-music
- sublime-music.dist
- ytui-music

  :x: 22 packages failed to build:

- dotnetCorePackages.dotnet_8.aspnetcore
- dotnetCorePackages.dotnet_8.aspnetcore.man
- dotnetCorePackages.dotnet_8.runtime
- dotnetCorePackages.dotnet_8.runtime.man
- dotnetCorePackages.dotnet_8.sdk
- dotnetCorePackages.dotnet_8.sdk.man
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.dotnet_9.aspnetcore
- dotnetCorePackages.dotnet_9.aspnetcore.man
- dotnetCorePackages.dotnet_9.runtime
- dotnetCorePackages.dotnet_9.runtime.man
- dotnetCorePackages.dotnet_9.sdk
- dotnetCorePackages.dotnet_9.sdk.man
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.man
- hydrus
- hydrus.doc
- jellyfin-media-player
- needle
- plex-media-player
- yafc-ce

  :white_check_mark: 56 packages built:

- ani-cli
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dark-mode-notify
- darwin.openwith
- dmlive
- dockutil
- dra-cla
- ff2mpv
- ff2mpv-go
- ghidra-extensions.ghidraninja-ghidra-scripts
- gonic
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- invidtui
- klipperscreen
- mov-cli
- mov-cli.dist
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- pipe-viewer
- pipe-viewer.devdoc
- protoc-gen-swift
- python311Packages.mpv
- python311Packages.mpv.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- somafm-cli
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- subtitleedit
- supersonic
- swift (swiftPackages.swift)
- swift-format (swiftPackages.swift-format)
- swift.man (swiftPackages.swift.man)
- swiftPackages.XCTest
- swiftPackages.swift-docc
- swiftPackages.swift-driver
- swiftPackages.swift-unwrapped
- swiftPackages.swift-unwrapped.dev
- swiftPackages.swift-unwrapped.doc
- swiftPackages.swift-unwrapped.lib
- swiftPackages.swift-unwrapped.man
- swiftPackages.swiftNoSwiftDriver
- swiftPackages.swiftNoSwiftDriver.man
- swiftpm (swiftPackages.swiftpm)
- termusic
- tomato-c
- wtwitch
- xcodes
- youtube-tui
- ytfzf
