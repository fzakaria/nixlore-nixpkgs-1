From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: default to source-built sdk/runtimes
Date: Wed, 08 Jan 2025 14:59:44 +0000
Message-ID: <363008.c2577883541@nixpkgs.nixlore.dev>
In-Reply-To: <363008@nixpkgs.nixlore.dev>
References: <363008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363008#issuecomment-2577883541
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on darwin without the sandbox results in only existing failures:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 363008`

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- alcom
- certdump

  :x: 2 packages failed to build:

- dafny
- discordchatexporter-cli

  :white_check_mark: 68 packages built:

- ArchiSteamFarm
- avalonia-ilspy
- bicep
- blendfarm
- btcpayserver
- btcpayserver-altcoins
- clps2c-compiler
- cyclonedx-cli
- dependency-track
- depotdownloader
- dotnet-aspnetcore
- dotnet-aspnetcore.man
- dotnet-aspnetcore_9
- dotnet-aspnetcore_9.man
- dotnet-outdated
- dotnet-repl
- dotnet-runtime
- dotnet-runtime.man
- dotnet-runtime_9
- dotnet-runtime_9.man
- dotnet-sdk_9
- dotnet-sdk_9.man
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.dotnet_8.sdk
- dotnetCorePackages.dotnet_8.sdk.man
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.man
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_8_0-bin
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_8_0_3xx-bin
- dotnetCorePackages.sdk_9_0-bin
- famistudio
- formula
- garnet
- gh-gei
- git-credential-manager
- github-runner
- ilspycmd
- imewlconverter
- jackett
- jellyfin
- juniper
- knossosnet
- kryptor
- libation
- lubelogger
- marksman
- mesen
- msbuild-structured-log-viewer
- msgraph-cli
- nbxplorer
- openutau
- prowlarr
- radarr
- recyclarr
- ryujinx-greemdev
- seq-cli
- smtp4dev
- torrentstream
- vrcadvert
- whisparr
- wiseunpacker
- yafc-ce
