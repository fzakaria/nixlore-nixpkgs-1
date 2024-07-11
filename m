From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: .NET 6/7 are EOL
Date: Thu, 11 Jul 2024 15:20:52 +0000
Message-ID: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.NET 7 went EOL on 14th May 2024[^1]. Similar to #202572, which dealt with the deprecation of .NET Core 3.1, we should make an effort to update or patch packages whick rely on .NET 7.

## Packages

- [ ] `pkgs/applications/audio/famistudio/default.nix`
- [x] `pkgs/applications/audio/openutau/default.nix`
  - #340611 
- [ ] `pkgs/applications/blockchains/wasabibackend/default.nix`
- [ ] `pkgs/applications/editors/jetbrains/default.nix`
- [x] `pkgs/applications/graphics/pinta/default.nix`
  - #327375
- [ ] `pkgs/by-name/be/beatsabermodmanager/package.nix`
  - #339370
- [x] `pkgs/by-name/do/dotnet-outdated/package.nix`
  - #361048
- [ ] `pkgs/by-name/lu/lumafly/package.nix`
- [ ] `pkgs/by-name/pa/pablodraw/package.nix`
- [ ] `pkgs/by-name/pu/pupdate/package.nix`
- [x] `pkgs/by-name/re/retrospy/package.nix`
  - #326461
- [x] `pkgs/by-name/ro/roslyn-ls/package.nix`
  - #318497
- [x] `pkgs/development/tools/fsautocomplete/default.nix`
  - #326130
- [x] `pkgs/development/tools/misc/netcoredbg/default.nix`
  - #329845
- [x] `pkgs/development/tools/omnisharp-roslyn/default.nix`
  - #343690
- [ ] `pkgs/games/vintagestory/default.nix`
- [x] `pkgs/tools/security/certdump/default.nix`
  - #352540

[^1]: https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326335
