From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-24.11] dotnet-sdk_10: update and related fixes
Date: Sun, 23 Mar 2025 16:01:27 +0000
Message-ID: <392378.c2746287335@nixpkgs.nixlore.dev>
In-Reply-To: <392378@nixpkgs.nixlore.dev>
References: <392378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392378#issuecomment-2746287335
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 392378`

---
### `x86_64-linux`

  :fast_forward: 40 packages marked as broken and skipped:

- avalonia
- beatsabermodmanager
- bililiverecorder
- blendfarm
- boogie
- dotnet-aspnetcore_6
- dotnet-aspnetcore_7
- dotnet-runtime_6
- dotnet-runtime_7
- dotnet-sdk_6
- dotnet-sdk_7
- dotnetCorePackages.aspnetcore_6_0
- dotnetCorePackages.aspnetcore_7_0
- dotnetCorePackages.runtime_6_0
- dotnetCorePackages.runtime_7_0
- dotnetCorePackages.sdk_6_0
- dotnetCorePackages.sdk_6_0_1xx
- dotnetCorePackages.sdk_6_0_4xx
- dotnetCorePackages.sdk_7_0
- dotnetCorePackages.sdk_7_0_1xx
- dotnetCorePackages.sdk_7_0_3xx
- dotnetCorePackages.sdk_7_0_4xx
- dotnetPackages.Boogie
- eventstore
- godot_4-mono
- godot_4-mono.debug
- godot_4-mono.man
- msbuild
- naps2
- networkminer
- openra
- pablodraw
- pupdate
- python311Packages.pythonnet
- python311Packages.pythonnet.dist
- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- roslyn
- vintagestory
- wasabibackend

  :x: 1 package failed to build:

- jackett

  :white_check_mark: 167 packages built:

- ArchiSteamFarm
- alcom
- alttpr-opentracker
- am2rlauncher
- avalonia-ilspy
- azure-functions-core-tools
- bicep
- btcpayserver
- btcpayserver-altcoins
- cavalier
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
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0)
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.runtime_8_0)
- dotnet-runtime_10 (dotnetCorePackages.runtime_10_0)
- dotnet-runtime_9 (dotnetCorePackages.runtime_9_0)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_2xx)
- dotnetCorePackages.dotnet_10.aspnetcore
- dotnetCorePackages.dotnet_10.aspnetcore.man
- dotnetCorePackages.dotnet_10.runtime
- dotnetCorePackages.dotnet_10.runtime.man
- dotnetCorePackages.dotnet_10.sdk
- dotnetCorePackages.dotnet_10.sdk.man
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man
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
- dotnetCorePackages.sdk_8_0_1xx
- dotnetCorePackages.sdk_8_0_3xx
- dotnetCorePackages.sdk_9_0_1xx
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
- ilspycmd
- inklecate
- jellyfin
- juniper
- kavita
- knossosnet
- kryptor
- libation
- lidarr
- lubelogger
- lumafly
- marksman
- mesen
- mqttmultimeter
- msgraph-cli
- nbxplorer
- netcoredbg
- nexusmods-app
- nexusmods-app-unfree
- omnisharp-roslyn
- opentabletdriver
- openutau
- osu-lazer
- parabolic
- pbm
- pinta
- pre-commit
- pre-commit.dist
- prowlarr
- ps3-disc-dumper
- python311Packages.asteroid-filterbanks
- python311Packages.asteroid-filterbanks.dist
- python311Packages.clr-loader
- python311Packages.clr-loader.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python312Packages.asteroid-filterbanks
- python312Packages.asteroid-filterbanks.dist
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- radarr
- readarr
- recyclarr
- renode
- renode-unstable
- retrospy
- roslyn-ls
- ryujinx
- rzls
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
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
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
- vrcadvert
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wiseunpacker
- xivlauncher
- yafc-ce
