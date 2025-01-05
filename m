From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop `darwinMinVersionHook` for macOS < 11
Date: Sun, 05 Jan 2025 15:02:53 +0000
Message-ID: <370693.c2571655544@nixpkgs.nixlore.dev>
In-Reply-To: <370693@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693#issuecomment-2571655544
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370693`

---
### `x86_64-darwin`

  :fast_forward: 14 packages marked as broken and skipped:

- anki
- anki.dist
- anki.doc
- anki.man
- ares
- blender
- ki
- ki.dist
- kikoplay
- mnemosyne
- mnemosyne.dist
- mpc-qt
- vulkan-caps-viewer
- ytui-music

  :x: 120 packages failed to build:

- ani-cli
- ansible-navigator
- ansible-navigator.dist
- bite
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- darwin.openwith
- ddnet
- dmlive
- dolphin-emu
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
- dra-cla
- fastfetch
- fastfetch.man
- ff2mpv
- ff2mpv-go
- gfxstream
- ghidra-extensions.ghidraninja-ghidra-scripts
- gonic
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hydrus
- hydrus.doc
- invidtui
- iscc
- jellyfin-media-player
- klipperscreen
- libplacebo
- libplacebo_5
- moltenvk
- moltenvk.bin
- moltenvk.dev
- moonlight-qt
- mov-cli
- mov-cli.dist
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- ncnn
- needle
- openusd
- pam-watchid
- pipe-viewer
- pipe-viewer.devdoc
- plex-media-player
- protoc-gen-swift
- pugl
- python312Packages.mpv
- python312Packages.mpv.dist
- python312Packages.openusd
- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python312Packages.torchWithVulkan
- python312Packages.torchWithVulkan.cxxdev
- python312Packages.torchWithVulkan.dev
- python312Packages.torchWithVulkan.dist
- python312Packages.torchWithVulkan.lib
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.openusd
- rbdoom-3-bfg
- realcugan-ncnn-vulkan
- realesrgan-ncnn-vulkan
- rerun
- rutabaga_gfx
- scopehal-apps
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
- swiftformat
- taterclient-ddnet
- termusic
- tomato-c
- upscayl-ncnn
- vkquake
- vulkan-loader
- vulkan-loader.dev
- vulkan-tools
- wgpu-utils
- wtwitch
- xcodegen
- xcodes
- yafc-ce
- youtube-tui
- ytfzf
- zed-editor

  :white_check_mark: 10 packages built:

- conduwuit
- dosbox-staging
- dosbox-staging.man
- golem
- materialx (python312Packages.materialx)
- out-of-tree
- podman
- podman.man
- python313Packages.materialx
- vfkit

---
### `aarch64-darwin`

  :fast_forward: 14 packages marked as broken and skipped:

- anki
- anki.dist
- anki.doc
- anki.man
- ares
- blender
- ki
- ki.dist
- kikoplay
- mnemosyne
- mnemosyne.dist
- mpc-qt
- vulkan-caps-viewer
- ytui-music

  :x: 54 packages failed to build:

- ansible-navigator
- ansible-navigator.dist
- dmlive
- dolphin-emu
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
- gonic
- hydrus
- hydrus.doc
- invidtui
- jellyfin-media-player
- moonlight-qt
- mov-cli
- mov-cli.dist
- needle
- openusd
- plex-media-player
- protoc-gen-swift
- python312Packages.openusd
- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python312Packages.torchWithVulkan
- python312Packages.torchWithVulkan.cxxdev
- python312Packages.torchWithVulkan.dev
- python312Packages.torchWithVulkan.dist
- python312Packages.torchWithVulkan.lib
- python313Packages.openusd
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- supersonic
- swift-format (swiftPackages.swift-format)
- swiftPackages.swift-docc
- swiftformat
- termusic
- tomato-c
- wtwitch
- xcodegen
- xcodes
- yafc-ce
- youtube-tui
- ytfzf

  :white_check_mark: 78 packages built:

- ani-cli
- bite
- conduwuit
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dark-mode-notify
- darwin.openwith
- ddnet
- dockutil
- dosbox-staging
- dosbox-staging.man
- dra-cla
- fastfetch
- fastfetch.man
- ff2mpv
- ff2mpv-go
- gfxstream
- ghidra-extensions.ghidraninja-ghidra-scripts
- golem
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- klipperscreen
- libplacebo
- libplacebo_5
- materialx (python312Packages.materialx)
- moltenvk
- moltenvk.bin
- moltenvk.dev
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- ncnn
- out-of-tree
- pam-watchid
- pipe-viewer
- pipe-viewer.devdoc
- podman
- podman.man
- pugl
- python312Packages.mpv
- python312Packages.mpv.dist
- python313Packages.materialx
- python313Packages.mpv
- python313Packages.mpv.dist
- rbdoom-3-bfg
- realcugan-ncnn-vulkan
- realesrgan-ncnn-vulkan
- rerun
- rutabaga_gfx
- ryujinx-greemdev
- scopehal-apps
- somafm-cli
- subtitleedit
- swift (swiftPackages.swift)
- swift.man (swiftPackages.swift.man)
- swiftPackages.XCTest
- swiftPackages.swift-driver
- swiftPackages.swift-unwrapped
- swiftPackages.swift-unwrapped.dev
- swiftPackages.swift-unwrapped.doc
- swiftPackages.swift-unwrapped.lib
- swiftPackages.swift-unwrapped.man
- swiftPackages.swiftNoSwiftDriver
- swiftPackages.swiftNoSwiftDriver.man
- swiftpm (swiftPackages.swiftpm)
- taterclient-ddnet
- upscayl-ncnn
- vfkit
- vkquake
- vulkan-loader
- vulkan-loader.dev
- vulkan-tools
- wgpu-utils
- zed-editor
