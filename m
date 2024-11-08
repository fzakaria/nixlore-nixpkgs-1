From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: Workaround Hydra darwin build problem
Date: Fri, 08 Nov 2024 00:51:30 +0000
Message-ID: <354192.c2463528020@nixpkgs.nixlore.dev>
In-Reply-To: <354192@nixpkgs.nixlore.dev>
References: <354192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354192#issuecomment-2463528020
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354192`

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

  :x: 11 packages failed to build:

- dotnetCorePackages.dotnet_9.aspnetcore
- dotnetCorePackages.dotnet_9.runtime
- dotnetCorePackages.dotnet_9.sdk
- dotnetCorePackages.dotnet_9.sdk.artifacts
- dotnetCorePackages.dotnet_9.vmr
- gonic
- hydrus
- hydrus.doc
- mov-cli
- mov-cli.dist
- termusic

  :white_check_mark: 60 packages built:

- ani-cli
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dark-mode-notify
- darwin.openwith
- dmlive
- dockutil
- dotnetCorePackages.dotnet_8.aspnetcore
- dotnetCorePackages.dotnet_8.runtime
- dotnetCorePackages.dotnet_8.sdk
- dotnetCorePackages.dotnet_8.sdk.artifacts
- dotnetCorePackages.dotnet_8.vmr
- dra-cla
- ff2mpv
- ff2mpv-go
- ghidra-extensions.ghidraninja-ghidra-scripts
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- invidtui
- jellyfin-media-player
- klipperscreen
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- needle
- pipe-viewer
- pipe-viewer.devdoc
- plex-media-player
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
- tomato-c
- wtwitch
- xcodes
- yafc-ce
- youtube-tui
- ytfzf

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

  :x: 18 packages failed to build:

- dotnetCorePackages.dotnet_8.aspnetcore
- dotnetCorePackages.dotnet_8.runtime
- dotnetCorePackages.dotnet_8.sdk
- dotnetCorePackages.dotnet_8.sdk.artifacts
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_9.aspnetcore
- dotnetCorePackages.dotnet_9.runtime
- dotnetCorePackages.dotnet_9.sdk
- dotnetCorePackages.dotnet_9.sdk.artifacts
- dotnetCorePackages.dotnet_9.vmr
- gonic
- hydrus
- hydrus.doc
- mov-cli
- mov-cli.dist
- needle
- termusic
- yafc-ce

  :white_check_mark: 51 packages built:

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
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- invidtui
- jellyfin-media-player
- klipperscreen
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- pipe-viewer
- pipe-viewer.devdoc
- plex-media-player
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
- tomato-c
- wtwitch
- xcodes
- youtube-tui
- ytfzf
