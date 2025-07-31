From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Port mcpelauncher to macOS with Qt5 support
Date: Thu, 31 Jul 2025 07:23:23 +0000
Message-ID: <424123.c3138838271@nixpkgs.nixlore.dev>
In-Reply-To: <424123@nixpkgs.nixlore.dev>
References: <424123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424123#issuecomment-3138838271
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erkingoksuu how do I run it? It builds but says it could not launch when I try to run it:

```
00:22:04 Trace [LinkerUtils] Loaded OS library libm.dylib
linker: mcpelauncher_linker_notifylldb /nix/store/13wqf9cjjjjc1zzlpzw9d47w9wk1mkaa-mcpelauncher-client-qt5-1.4.1/share/mcpelauncher/lib/arm64-v8a/libc.so 0x10e282000
linker: mcpelauncher_linker_notifylldb /nix/store/13wqf9cjjjjc1zzlpzw9d47w9wk1mkaa-mcpelauncher-client-qt5-1.4.1/share/mcpelauncher/lib/arm64-v8a/liblog.so 0x10e402000
00:22:04 Trace [LinkerUtils] Loaded OS library libz.dylib
00:22:04 Error [LAUNCHER] Could not find the game, use the -dg flag to fix this error. Original Error: Failed to find data file: lib/arm64-v8a/libminecraftpe.so

[nix-shell:~/.cache/nixpkgs-review/pr-424123]$ mcpelauncher-ui-qt
qt.qpa.plugin: Could not find the Qt platform plugin "cocoa" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Abort trap: 6              mcpelauncher-ui-qt
```
