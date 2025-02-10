From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: Fix dependency cycle between `out` and `lib` outputs
Date: Mon, 10 Feb 2025 03:15:53 +0000
Message-ID: <380775.c2646827808@nixpkgs.nixlore.dev>
In-Reply-To: <380775@nixpkgs.nixlore.dev>
References: <380775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380775#issuecomment-2646827808
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380775`

---
### `aarch64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- lldb_12
- lldb_12.dev
- lldb_13
- lldb_13.dev
- llvmPackages_12.lldb
- llvmPackages_12.lldb.dev
- llvmPackages_12.lldbPlugins.llef
- llvmPackages_13.lldb
- llvmPackages_13.lldb.dev
- llvmPackages_13.lldbPlugins.llef

  :x: 4 packages failed to build:

- lldb_17 (llvmPackages_17.lldb)
- lldb_17.dev (llvmPackages_17.lldb.dev)
- llvmPackages_17.lldb-manpages
- llvmPackages_17.lldbPlugins.llef

  :white_check_mark: 26 packages built:

- jetbrains.aqua
- jetbrains.idea-ultimate
- lldb (lldb_19, llvmPackages.lldb, llvmPackages_19.lldb, vscode-extensions.llvm-org.lldb-vscode)
- lldb.dev (lldb_19.dev, llvmPackages.lldb.dev, llvmPackages_19.lldb.dev, vscode-extensions.llvm-org.lldb-vscode.dev)
- lldb_14 (llvmPackages_14.lldb)
- lldb_14.dev (llvmPackages_14.lldb.dev)
- lldb_15 (llvmPackages_15.lldb)
- lldb_15.dev (llvmPackages_15.lldb.dev)
- lldb_16 (llvmPackages_16.lldb)
- lldb_16.dev (llvmPackages_16.lldb.dev)
- lldb_18 (llvmPackages_18.lldb)
- lldb_18.dev (llvmPackages_18.lldb.dev)
- lldb_20 (llvmPackages_20.lldb)
- lldb_20.dev (llvmPackages_20.lldb.dev)
- llvmPackages.lldb-manpages (llvmPackages_19.lldb-manpages)
- llvmPackages.lldbPlugins.llef (llvmPackages_19.lldbPlugins.llef)
- llvmPackages_14.lldbPlugins.llef
- llvmPackages_15.lldb-manpages
- llvmPackages_15.lldbPlugins.llef
- llvmPackages_16.lldb-manpages
- llvmPackages_16.lldbPlugins.llef
- llvmPackages_18.lldb-manpages
- llvmPackages_18.lldbPlugins.llef
- llvmPackages_20.lldb-manpages
- llvmPackages_20.lldbPlugins.llef
- vscode-extensions.vadimcn.vscode-lldb
