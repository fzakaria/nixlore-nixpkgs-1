From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Wed, 28 Feb 2024 07:30:28 +0000
Message-ID: <291640.c1968386771@nixpkgs.nixlore.dev>
In-Reply-To: <291640@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#issuecomment-1968386771
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

W.r.t .NET build infrastructure updates. Some packages failed to build their web UI likely because of #253156, but otherwise looks good.

---

Result of `nixpkgs-review pr 291640` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- audiobookshelf
- jellyfin
- kavita
- slskd
- sonarr

  60 packages built:

- ArchiSteamFarm
- BeatSaberModManager
- alttpr-opentracker
- avalonia-ilspy
- azure-functions-core-tools
- boogie (dotnetPackages.Boogie)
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
- eventstore
- fable
- fantomas
- formula
- fsautocomplete
- galaxy-buds-client
- git-credential-manager
- github-runner
- ilspycmd
- inklecate
- jackett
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
- nuget-to-nix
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
- space-station-14-launcher
- tests.dotnet.project-references
- tone
- torrentstream
- wasabibackend
- xivlauncher
