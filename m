From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appium-inspector: 2024.12.1 -> 2025.3.1
Date: Sun, 23 Mar 2025 18:37:44 +0000
Message-ID: <391819.c2746358667@nixpkgs.nixlore.dev>
In-Reply-To: <391819@nixpkgs.nixlore.dev>
References: <391819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391819#issuecomment-2746358667
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant part of logs:
```rust
appium-inspector>   ⨯ open /private/tmp/nix-build-appium-inspector-2025.3.1.drv-0/source/release/mac/Electron.app/Contents/Frameworks/Electron Helper (GPU).app/Contents/Info.plist: permission denied
appium-inspector>   ⨯ /private/tmp/nix-build-appium-inspector-2025.3.1.drv-0/source/node_modules/app-builder-bin/mac/app-builder_amd64 process failed ERR_ELECTRON_BUILDER_CANNOT_EXECUTE
appium-inspector> Exit code:
appium-inspector> 1  failedTask=build stackTrace=Error: /private/tmp/nix-build-appium-inspector-2025.3.1.drv-0/source/node_modules/app-builder-bin/mac/app-builder_amd64 process failed ERR_ELECTRON_BUILDER_CANNOT_EXECUTE
appium-inspector> Exit code:
appium-inspector> 1
appium-inspector>     at ChildProcess.<anonymous> (/private/tmp/nix-build-appium-inspector-2025.3.1.drv-0/source/node_modules/builder-util/src/util.ts:255:14)
appium-inspector>     at Object.onceWrapper (node:events:633:26)
appium-inspector>     at ChildProcess.emit (node:events:518:28)
appium-inspector>     at maybeClose (node:internal/child_process:1101:16)
appium-inspector>     at Socket.<anonymous> (node:internal/child_process:456:11)
appium-inspector>     at Socket.emit (node:events:518:28)
appium-inspector>     at Pipe.<anonymous> (node:net:351:12)
```
