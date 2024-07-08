From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: fix aot compilation
Date: Mon, 08 Jul 2024 01:02:15 +0000
Message-ID: <309409.c2212708969@nixpkgs.nixlore.dev>
In-Reply-To: <309409@nixpkgs.nixlore.dev>
References: <309409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309409#issuecomment-2212708969
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 309409` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  9 packages failed to build:

- godot3-mono
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-headless.dev
- godot3-mono-headless.man
- godot3-mono-server
- godot3-mono.dev
- godot3-mono.man

  140 packages built:

- ArchiSteamFarm
- alttpr-opentracker
- am2rlauncher
- audiobookshelf
- avalonia-ilspy
- azure-functions-core-tools
- beatsabermodmanager
- bicep
- bililiverecorder
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- cavalier
- celeste64
- certdump
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- denaro
- depotdownloader
- discordchatexporter-cli
- dotnet-aspnetcore (dotnet-aspnetcore_6 ,dotnetCorePackages.aspnetcore_6_0)
- dotnet-aspnetcore_7 (dotnetCorePackages.aspnetcore_7_0)
- dotnet-aspnetcore_8 (dotnetCorePackages.aspnetcore_8_0)
- dotnet-outdated
- dotnet-runtime (dotnet-runtime_6 ,dotnetCorePackages.runtime_6_0)
- dotnet-runtime_7 (dotnetCorePackages.runtime_7_0)
- dotnet-runtime_8 (dotnetCorePackages.runtime_8_0)
- dotnet-sdk (dotnet-sdk_6 ,dotnetCorePackages.sdk_6_0 ,dotnetCorePackages.sdk_6_0_4xx)
- dotnet-sdk_7 (dotnetCorePackages.sdk_7_0 ,dotnetCorePackages.sdk_7_0_4xx)
- dotnet-sdk_8 (dotnetCorePackages.sdk_8_0 ,dotnetCorePackages.sdk_8_0_3xx)
- dotnetCorePackages.aspnetcore_9_0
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
- dotnetCorePackages.runtime_9_0
- dotnetCorePackages.sdk_6_0_1xx
- dotnetCorePackages.sdk_7_0_1xx
- dotnetCorePackages.sdk_7_0_3xx
- dotnetCorePackages.sdk_8_0_1xx
- dotnetCorePackages.sdk_8_0_2xx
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
- ilspycmd
- inklecate
- jackett
- jellyfin
- jetbrains.clion
- jetbrains.rider
- kavita
- knossosnet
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
- nuget-to-nix
- omnisharp-roslyn
- openra
- opentabletdriver
- openutau
- osu-lazer
- pablodraw
- parabolic
- pbm
- pinta
- pre-commit
- pre-commit.dist
- prowlarr
- ps3-disc-dumper
- pupdate
- python311Packages.asteroid-filterbanks
- python311Packages.asteroid-filterbanks.dist
- python311Packages.clr-loader
- python311Packages.clr-loader.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.pythonnet
- python311Packages.pythonnet.dist
- python312Packages.asteroid-filterbanks
- python312Packages.asteroid-filterbanks.dist
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- radarr
- readarr
- retrospy
- roslyn
- roslyn-ls
- ryujinx
- scarab
- slskd
- sonarr
- space-station-14-launcher
- technitium-dns-server
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.without-fallback
- tests.writers.simple.fsharp
- tests.writers.simple.fsharpNoNugetDeps
- tone
- torrentstream
- vintagestory
- wasabibackend
- xivlauncher
