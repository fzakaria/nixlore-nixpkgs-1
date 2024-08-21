From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: august 2024 upgrades
Date: Wed, 21 Aug 2024 21:54:37 +0000
Message-ID: <335969.c2303075201@nixpkgs.nixlore.dev>
In-Reply-To: <335969@nixpkgs.nixlore.dev>
References: <335969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335969#issuecomment-2303075201
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 335969` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- ryujinx
- tests.writers.simple.fsharp

  157 packages built:

- ArchiSteamFarm
- alttpr-opentracker
- am2rlauncher
- avalonia-ilspy
- azure-functions-core-tools
- beatsabermodmanager
- bicep
- bililiverecorder
- blendfarm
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
- dotnet-aspnetcore_8 (dotnetCorePackages.aspnetcore_8_0)
- dotnet-outdated
- dotnet-runtime (dotnet-runtime_6 ,dotnetCorePackages.runtime_6_0)
- dotnet-runtime_8 (dotnetCorePackages.runtime_8_0)
- dotnet-sdk (dotnet-sdk_6 ,dotnetCorePackages.sdk_6_0 ,dotnetCorePackages.sdk_6_0_4xx)
- dotnet-sdk_7 (dotnetCorePackages.sdk_7_0 ,dotnetCorePackages.sdk_7_0_4xx)
- dotnet-sdk_8 (dotnetCorePackages.sdk_8_0 ,dotnetCorePackages.sdk_8_0_4xx)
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
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- radarr
- readarr
- renode
- renode-unstable
- retrospy
- roslyn
- roslyn-ls
- scarab
- slskd
- sonarr
- space-station-14-launcher
- tagger
- technitium-dns-server
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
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
- wasabibackend
- whisper-ctranslate2
- whisper-ctranslate2.dist
- xivlauncher
