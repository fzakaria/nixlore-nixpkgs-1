From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_[14-17].lldb: fix build with clang-19
Date: Thu, 16 Jan 2025 04:58:11 +0000
Message-ID: <373938.c2594538227@nixpkgs.nixlore.dev>
In-Reply-To: <373938@nixpkgs.nixlore.dev>
References: <373938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373938#issuecomment-2594538227
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373938`

---
### `aarch64-linux`

  :fast_forward: 14 packages marked as broken and skipped:

- lldb_12
- lldb_12.dev
- lldb_12.lib
- lldb_13
- lldb_13.dev
- lldb_13.lib
- llvmPackages_12.lldb
- llvmPackages_12.lldb.dev
- llvmPackages_12.lldb.lib
- llvmPackages_12.lldbPlugins.llef
- llvmPackages_13.lldb
- llvmPackages_13.lldb.dev
- llvmPackages_13.lldb.lib
- llvmPackages_13.lldbPlugins.llef

  :x: 20 packages failed to build:

- jetbrains.aqua
- jetbrains.idea-ultimate
- lldb (lldb_19 ,llvmPackages.lldb ,llvmPackages_19.lldb ,vscode-extensions.llvm-org.lldb-vscode)
- lldb.dev (lldb_19.dev ,llvmPackages.lldb.dev ,llvmPackages_19.lldb.dev ,vscode-extensions.llvm-org.lldb-vscode.dev)
- lldb.lib (lldb_19.lib ,llvmPackages.lldb.lib ,llvmPackages_19.lldb.lib ,vscode-extensions.llvm-org.lldb-vscode.lib)
- lldb_15 (llvmPackages_15.lldb)
- lldb_15.dev (llvmPackages_15.lldb.dev)
- lldb_15.lib (llvmPackages_15.lldb.lib)
- lldb_16 (llvmPackages_16.lldb)
- lldb_16.dev (llvmPackages_16.lldb.dev)
- lldb_16.lib (llvmPackages_16.lldb.lib)
- lldb_17 (llvmPackages_17.lldb)
- lldb_17.dev (llvmPackages_17.lldb.dev)
- lldb_17.lib (llvmPackages_17.lldb.lib)
- llvmPackages.lldbPlugins.llef (llvmPackages_19.lldbPlugins.llef)
- llvmPackages_15.lldbPlugins.llef
- llvmPackages_16.lldbPlugins.llef
- llvmPackages_17.lldb-manpages
- llvmPackages_17.lldbPlugins.llef
- vscode-extensions.vadimcn.vscode-lldb

  :white_check_mark: 12 packages built:

- lldb_14 (llvmPackages_14.lldb)
- lldb_14.dev (llvmPackages_14.lldb.dev)
- lldb_14.lib (llvmPackages_14.lldb.lib)
- lldb_18 (llvmPackages_18.lldb)
- lldb_18.dev (llvmPackages_18.lldb.dev)
- lldb_18.lib (llvmPackages_18.lldb.lib)
- llvmPackages.lldb-manpages (llvmPackages_19.lldb-manpages)
- llvmPackages_14.lldbPlugins.llef
- llvmPackages_15.lldb-manpages
- llvmPackages_16.lldb-manpages
- llvmPackages_18.lldb-manpages
- llvmPackages_18.lldbPlugins.llef
