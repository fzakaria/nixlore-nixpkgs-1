From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 20:07:22 +0000
Message-ID: <339953.c2334736977@nixpkgs.nixlore.dev>
In-Reply-To: <339953@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#issuecomment-2334736977
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running it again to see if there were any transient errors. It seems to take a while on a few packages. Dotnet 8 not building would trouble me more than 9....

Result of `nixpkgs-review pr 339953` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- certdump
- pablodraw
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  12 packages failed to build:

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

  70 packages built:

- ArchiSteamFarm
- avalonia-ilspy
- azure-functions-core-tools
- bicep
- blendfarm
- boogie
- btcpayserver
- btcpayserver-altcoins
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- depotdownloader
- dotnet-outdated
- dotnet-sdk
- dotnet-sdk_7
- dotnet-sdk_8
- dotnetCorePackages.sdk_6_0_1xx
- dotnetCorePackages.sdk_7_0_1xx
- dotnetCorePackages.sdk_7_0_3xx
- dotnetCorePackages.sdk_8_0_1xx
- dotnetCorePackages.sdk_8_0_3xx
- dotnetCorePackages.sdk_9_0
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
- nixpkgs-manual
- nuget-to-nix
- omnisharp-roslyn
- openutau
- pre-commit
- pre-commit.dist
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
- recyclarr
- roslyn
- roslyn-ls
- sonarr
- torrentstream
- vimPluginsUpdater
- wiseunpacker
