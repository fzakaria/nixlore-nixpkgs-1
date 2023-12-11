From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.11] dotnet-sdk: 6.0.416 -> 6.0.417, dotnet-sdk_7: 7.0.403 -> 7.0.404, dotnet-sdk_8: 8.0.100-rc.2.23502.2 -> 8.0.100
Date: Mon, 11 Dec 2023 08:01:36 +0000
Message-ID: <273413.c1849507440@nixpkgs.nixlore.dev>
In-Reply-To: <273413@nixpkgs.nixlore.dev>
References: <273413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273413#issuecomment-1849507440
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests.writers.simple.fsharp` is already broken on release-23.11 (#273499).

---
Result of `nixpkgs-review pr 273413` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- tests.writers.simple.fsharp

  115 packages built:

- ArchiSteamFarm
- BeatSaberModManager
- alttpr-opentracker
- audiobookshelf
- avalonia-ilspy
- bililiverecorder
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- csharp-ls
- dafny
- denaro
- depotdownloader
- discordchatexporter-cli
- dotnet-aspnetcore (dotnet-aspnetcore_6 ,dotnetCorePackages.aspnetcore_6_0)
- dotnet-aspnetcore_7 (dotnetCorePackages.aspnetcore_7_0)
- dotnet-aspnetcore_8 (dotnetCorePackages.aspnetcore_8_0)
- dotnet-runtime (dotnet-runtime_6 ,dotnetCorePackages.runtime_6_0)
- dotnet-runtime_7 (dotnetCorePackages.runtime_7_0)
- dotnet-runtime_8 (dotnetCorePackages.runtime_8_0)
- dotnet-sdk (dotnet-sdk_6 ,dotnetCorePackages.sdk_6_0)
- dotnet-sdk_7 (dotnetCorePackages.sdk_7_0)
- dotnet-sdk_8 (dotnetCorePackages.sdk_8_0)
- eventstore
- fable
- famistudio
- fantomas
- formula
- fsautocomplete
- galaxy-buds-client
- git-credential-manager
- github-runner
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
- jetbrains.rider
- kavita
- libation
- lidarr
- marksman
- mqttmultimeter
- msbuild
- nbxplorer
- netcoredbg
- networkminer
- nuget-to-nix
- omnisharp-roslyn
- openra
- opentabletdriver
- openutau
- osu-lazer
- pbm
- pinta
- pocket-updater-utility
- pre-commit
- pre-commit.dist
- prowlarr
- ps3-disc-dumper
- python310Packages.clr-loader
- python310Packages.clr-loader.dist
- python310Packages.fastai
- python310Packages.fastai.dist
- python310Packages.pythonnet
- python310Packages.pythonnet.dist
- python310Packages.spacy
- python310Packages.spacy-lookups-data
- python310Packages.spacy-lookups-data.dist
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.spacy.dist
- python310Packages.textacy
- python310Packages.textacy.dist
- python310Packages.textnets
- python310Packages.textnets.dist
- python310Packages.weasel
- python310Packages.weasel.dist
- python311Packages.clr-loader
- python311Packages.clr-loader.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.pythonnet
- python311Packages.pythonnet.dist
- python311Packages.spacy
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.textnets
- python311Packages.textnets.dist
- python311Packages.weasel
- python311Packages.weasel.dist
- radarr
- readarr
- roslyn
- ryujinx
- scarab
- slskd
- space-station-14-launcher
- tone
- vintagestory
- wasabibackend
- xivlauncher
