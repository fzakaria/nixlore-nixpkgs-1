From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] dotnet-sdk_8: 8.0.101 -> 8.0.201, dotnet-sdk_7: 7.0.405 -> 7.0.406, dotnet-sdk: 6.0.418 -> 6.0.419
Date: Sun, 18 Feb 2024 18:58:10 +0000
Message-ID: <289808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289808
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

https://github.com/dotnet/core/blob/main/release-notes/8.0/8.0.2/8.0.2.md
https://github.com/dotnet/core/blob/main/release-notes/7.0/7.0.16/7.0.16.md
https://github.com/dotnet/core/blob/main/release-notes/6.0/6.0.27/6.0.27.md

Fixes CVE-2024-21386, CVE-2024-21404

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  98 packages built:

- ArchiSteamFarm
- BeatSaberModManager
- alttpr-opentracker
- audiobookshelf
- avalonia-ilspy
- azure-functions-core-tools
- bililiverecorder
- boogie
- btcpayserver
- btcpayserver-altcoins
- celeste64
- certdump
- csharp-ls
- csharpier
- csharprepl
- dafny
- denaro
- depotdownloader
- discordchatexporter-cli
- dotnet-aspnetcore
- dotnet-aspnetcore_7
- dotnet-aspnetcore_8
- dotnet-runtime
- dotnet-runtime_7
- dotnet-runtime_8
- dotnet-sdk
- dotnet-sdk_7
- dotnet-sdk_8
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
- knossosnet
- libation
- lidarr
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
- pre-commit
- pre-commit.dist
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
- roslyn
- roslyn-ls
- ryujinx
- scarab
- slskd
- sonarr
- space-station-14-launcher
- tone
- torrentstream
- vintagestory
- wasabibackend
- xivlauncher

@NixOS/dotnet

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/289808
base-commit: c1cebaeb16b06db581fe1c8664e1b35537109e0b
