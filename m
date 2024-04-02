From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `buildDotnetModule`: fix handling `executables` with an empty list
Date: Tue, 02 Apr 2024 16:19:05 +0000
Message-ID: <295844.c2032500015@nixpkgs.nixlore.dev>
In-Reply-To: <295844@nixpkgs.nixlore.dev>
References: <295844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295844#issuecomment-2032500015
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the change to `-v` and removing `__structuredAttrs`:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  66 packages built:

- ArchiSteamFarm
- BeatSaberModManager
- alttpr-opentracker
- am2rlauncher
- audiobookshelf
- avalonia-ilspy
- azure-functions-core-tools
- bicep
- boogie
- btcpayserver
- btcpayserver-altcoins
- cavalier
- celeste64
- certdump
- csharp-ls
- csharpier
- csharprepl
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
- git-credential-manager
- github-runner
- ilspycmd
- inklecate
- jackett
- jellyfin
- kavita
- knossosnet
- libation
- lubelogger
- marksman
- mqttmultimeter
- msbuild
- naps2
- nbxplorer
- netcoredbg
- networkminer
- omnisharp-roslyn
- openra
- opentabletdriver
- openutau
- osu-lazer
- parabolic
- pbm
- pinta
- ps3-disc-dumper
- pupdate
- roslyn
- roslyn-ls
- ryujinx
- scarab
- slskd
- space-station-14-launcher
- tone
- torrentstream
- wasabibackend
- xivlauncher
