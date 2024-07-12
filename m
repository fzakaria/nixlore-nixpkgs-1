From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: fix build and mark as unbroken on darwin
Date: Fri, 12 Jul 2024 16:49:39 +0000
Message-ID: <326588.c2225956596@nixpkgs.nixlore.dev>
In-Reply-To: <326588@nixpkgs.nixlore.dev>
References: <326588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326588#issuecomment-2225956596
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 326588` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- anki
- anki.dist
- anki.doc
- anki.man
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist
- mpc-qt

  13 packages failed to build:

- dotnetCorePackages.dotnet_8.aspnetcore
- dotnetCorePackages.dotnet_8.runtime
- dotnetCorePackages.dotnet_8.sdk
- dotnetCorePackages.dotnet_8.sdk.artifacts
- dotnetCorePackages.dotnet_8.sdk.packages
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_9.aspnetcore
- dotnetCorePackages.dotnet_9.runtime
- dotnetCorePackages.dotnet_9.sdk
- dotnetCorePackages.dotnet_9.sdk.artifacts
- dotnetCorePackages.dotnet_9.sdk.packages
- dotnetCorePackages.dotnet_9.vmr
- gonic

  53 packages built:

- ani-cli
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dark-mode-notify
- dmlive
- dockutil
- dra-cla
- ff2mpv
- ff2mpv-go
- ghidra-extensions.ghidraninja-ghidra-scripts
- hydrus
- hydrus.doc
- invidtui
- klipperscreen
- mov-cli
- mov-cli.dist
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- needle
- photoqt
- plex-media-player
- python311Packages.mpv
- python311Packages.mpv.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- somafm-cli
- sourcekit-lsp
- subtitleedit
- supersonic
- swift
- swift-format
- swift.man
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
- swiftPackages.swiftpm
- tomato-c
- wtwitch
- xcodes
- youtube-tui
- ytfzf
