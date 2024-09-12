From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_{14,15,16,17}.lldb: use SWIG 4; swig3: drop
Date: Thu, 12 Sep 2024 18:41:11 +0000
Message-ID: <341384.c2346992979@nixpkgs.nixlore.dev>
In-Reply-To: <341384@nixpkgs.nixlore.dev>
References: <341384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341384#issuecomment-2346992979
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m bored of waiting for `x86_64-darwin`, but after sneaking in a tiny unrelated fix I seem to have at least partially fixed Swift:

Result of `nixpkgs-review pr 341384` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- lldb_12
- lldb_12.dev
- lldb_12.lib
- lldb_13
- lldb_13.dev
- lldb_13.lib
- llvmPackages_13.lldbPlugins.llef

  41 packages built:

- ghidra-extensions.ghidraninja-ghidra-scripts
- lldb_14
- lldb_14.dev
- lldb_14.lib
- lldb_15
- lldb_15.dev
- lldb_15.lib
- lldb_16
- lldb_16.dev
- lldb_16.lib
- lldb_17
- lldb_17.dev
- lldb_17.lib
- llvmPackages_14.lldbPlugins.llef
- llvmPackages_15.lldb-manpages
- llvmPackages_15.lldbPlugins.llef
- llvmPackages_16.lldb-manpages
- llvmPackages_16.lldbPlugins.llef
- llvmPackages_17.lldb-manpages
- llvmPackages_17.lldbPlugins.llef
- sourcekit-lsp
- swift
- swift-corelibs-libdispatch
- swift-corelibs-libdispatch.dev
- swift-corelibs-libdispatch.man
- swift-format
- swift.man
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
- swiftPackages.swiftpm
- vscode-extensions.vadimcn.vscode-lldb
