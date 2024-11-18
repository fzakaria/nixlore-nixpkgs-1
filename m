From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] dotnet: november 2024 upgrades and infrastructure changes
Date: Mon, 18 Nov 2024 20:36:01 +0000
Message-ID: <355753.c2484076971@nixpkgs.nixlore.dev>
In-Reply-To: <355753@nixpkgs.nixlore.dev>
References: <355753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355753#issuecomment-2484076971
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 355753`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 13 packages failed to build:

- cavalier
- pre-commit
- pre-commit.dist
- python311Packages.asteroid-filterbanks
- python311Packages.asteroid-filterbanks.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python312Packages.asteroid-filterbanks
- python312Packages.asteroid-filterbanks.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 171 packages built:

- ArchiSteamFarm
- alcom
- alttpr-opentracker
- am2rlauncher
- avalonia
- avalonia-ilspy
- azure-functions-core-tools
- beatsabermodmanager
- bicep
- bililiverecorder
- blendfarm
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- celeste64
- certdump
- clps2c-compiler
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- denaro
- dependency-track
- depotdownloader
- discordchatexporter-cli
- dotnet-aspnetcore (dotnet-aspnetcore_8 ,dotnetCorePackages.aspnetcore_8_0)
- dotnet-aspnetcore_6 (dotnetCorePackages.aspnetcore_6_0)
- dotnet-aspnetcore_7 (dotnetCorePackages.aspnetcore_7_0)
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8 ,dotnetCorePackages.runtime_8_0)
- dotnet-runtime_6 (dotnetCorePackages.runtime_6_0)
- dotnet-runtime_7 (dotnetCorePackages.runtime_7_0)
- dotnet-sdk (dotnet-sdk_8 ,dotnetCorePackages.sdk_8_0 ,dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_6 (dotnetCorePackages.sdk_6_0 ,dotnetCorePackages.sdk_6_0_4xx)
- dotnet-sdk_7 (dotnetCorePackages.sdk_7_0 ,dotnetCorePackages.sdk_7_0_4xx)
- dotnetCorePackages.aspnetcore_9_0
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
- dotnetCorePackages.runtime_9_0
- dotnetCorePackages.sdk_6_0_1xx
- dotnetCorePackages.sdk_7_0_1xx
- dotnetCorePackages.sdk_7_0_3xx
- dotnetCorePackages.sdk_8_0_1xx
- dotnetCorePackages.sdk_8_0_3xx
- dotnetCorePackages.sdk_9_0 (dotnetCorePackages.sdk_9_0_1xx)
- eventstore
- fable
- famistudio
- fantomas
- formula
- fsautocomplete
- galaxy-buds-client
- garnet
- gh-gei
- git-credential-manager
- github-runner
- gitversion
- godot3-mono
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-headless.dev
- godot3-mono-headless.man
- godot3-mono-server
- godot3-mono.dev
- godot3-mono.man
- godot_4-mono
- godot_4-mono.debug
- godot_4-mono.man
- ilspycmd
- inklecate
- jackett
- jellyfin
- jetbrains.clion
- jetbrains.rider
- juniper
- kavita
- knossosnet
- kryptor
- libation
- lidarr
- lubelogger
- lumafly
- marksman
- mqttmultimeter
- msbuild
- naps2
- nbxplorer
- netcoredbg
- networkminer
- nexusmods-app
- nexusmods-app-unfree
- omnisharp-roslyn
- openra
- opentabletdriver
- openutau
- osu-lazer
- pablodraw
- parabolic
- pbm
- pinta
- prowlarr
- ps3-disc-dumper
- pupdate
- python311Packages.clr-loader
- python311Packages.clr-loader.dist
- python311Packages.pythonnet
- python311Packages.pythonnet.dist
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- radarr
- readarr
- recyclarr
- renode
- renode-unstable
- retrospy
- roslyn
- roslyn-ls
- ryujinx
- scarab
- seq-cli
- skeditor
- slskd
- smtp4dev
- sonarr
- space-station-14-launcher
- tagger
- technitium-dns-server
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.without-fallback
- tests.writers.simple.fsharpNoNugetDeps
- tone
- torrentstream
- upgrade-assistant
- vintagestory
- vrcadvert
- wasabibackend
- wiseunpacker
- xivlauncher
- yafc-ce
