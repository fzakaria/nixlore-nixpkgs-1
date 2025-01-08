From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop `darwinMinVersionHook` for macOS < 11
Date: Wed, 08 Jan 2025 20:03:02 +0000
Message-ID: <370693.c2578536140@nixpkgs.nixlore.dev>
In-Reply-To: <370693@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693#issuecomment-2578536140
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to finally get a review through. Looks like no regressions with the sandbox off. I had to skip the .NET packages as they really didn’t want to build for whatever reason, but as they’re just downstream from Swift it should be fine. (Really this probably only needed packages that were directly touched building; I should implement the `--depth` option I’ve been wanting in `nixpkgs-review` since forever…)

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

  :x: 9 packages failed to build:

- dolphin-emu
- iscc
- jellyfin-media-player
- mov-cli
- mov-cli.dist
- needle
- plex-media-player
- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist

  :white_check_mark: 105 packages built:

- ani-cli
- ansible-navigator
- ansible-navigator.dist
- bite
- conduwuit
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- darwin.openwith
- ddnet
- dmlive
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
- gonic
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hydrus
- hydrus.doc
- invidtui
- klipperscreen
- libplacebo
- libplacebo_5
- materialx (python312Packages.materialx)
- moltenvk
- moltenvk.bin
- moltenvk.dev
- moonlight-qt
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- ncnn
- openusd
- out-of-tree
- pam-watchid
- pipe-viewer
- pipe-viewer.devdoc
- podman
- podman.man
- protoc-gen-swift
- pugl
- python312Packages.mpv
- python312Packages.mpv.dist
- python312Packages.openusd
- python312Packages.torchWithVulkan
- python312Packages.torchWithVulkan.cxxdev
- python312Packages.torchWithVulkan.dev
- python312Packages.torchWithVulkan.dist
- python312Packages.torchWithVulkan.lib
- python313Packages.materialx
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
- vfkit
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
