From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: convert makeWrapperArgs to an array
Date: Wed, 19 Jun 2024 18:29:27 +0000
Message-ID: <320851.c2179286780@nixpkgs.nixlore.dev>
In-Reply-To: <320851@nixpkgs.nixlore.dev>
References: <320851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320851#issuecomment-2179286780
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 320851` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nexusmods-app-unfree

  81 packages built:

- ArchiSteamFarm
- alttpr-opentracker
- am2rlauncher
- audiobookshelf
- avalonia-ilspy
- azure-functions-core-tools
- beatsabermodmanager
- bicep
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
- dotnet-outdated
- eventstore
- fable
- famistudio
- fantomas
- formula
- fsautocomplete
- galaxy-buds-client
- garnet
- git-credential-manager
- github-runner
- gitversion
- ilspycmd
- inklecate
- jackett
- jellyfin
- kavita
- knossosnet
- libation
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
- omnisharp-roslyn
- openra
- opentabletdriver
- openutau
- osu-lazer
- pablodraw
- parabolic
- pbm
- pinta
- ps3-disc-dumper
- pupdate
- retrospy
- roslyn
- roslyn-ls
- ryujinx
- scarab
- slskd
- space-station-14-launcher
- technitium-dns-server
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.without-fallback
- tone
- torrentstream
- wasabibackend
- xivlauncher

`nexusmods-app-unfree` seems to build on its own so seems to be some kind of flakyness/concurrency issue, probably unrelated to this PR.
