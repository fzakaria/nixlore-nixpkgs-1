From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: august 2024 upgrades
Date: Thu, 22 Aug 2024 17:35:31 +0000
Message-ID: <335969.c2305295923@nixpkgs.nixlore.dev>
In-Reply-To: <335969@nixpkgs.nixlore.dev>
References: <335969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335969#issuecomment-2305295923
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 335969` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- certdump
- pablodraw

  6 packages failed to build:

- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  87 packages built:

- ArchiSteamFarm
- avalonia-ilspy
- azure-functions-core-tools
- bicep
- bililiverecorder
- blendfarm
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- depotdownloader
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
- famistudio
- fantomas
- formula
- fsautocomplete
- garnet
- gh-gei
- git-credential-manager
- github-runner
- gitversion
- ilspycmd
- jackett
- jellyfin
- juniper
- knossosnet
- kryptor
- libation
- lubelogger
- marksman
- msbuild
- nbxplorer
- netcoredbg
- omnisharp-roslyn
- openutau
- pre-commit
- pre-commit.dist
- prowlarr
- python311Packages.asteroid-filterbanks
- python311Packages.asteroid-filterbanks.dist
- python311Packages.clr-loader
- python311Packages.clr-loader.dist
- python311Packages.pythonnet
- python311Packages.pythonnet.dist
- python312Packages.asteroid-filterbanks
- python312Packages.asteroid-filterbanks.dist
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- radarr
- roslyn
- roslyn-ls
- sonarr
- tests.dotnet.structured-attrs.no-structured-attrs
- torrentstream
