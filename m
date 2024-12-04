From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beatsabermodmanager: 0.0.5 -> 0.0.7
Date: Wed, 04 Dec 2024 21:16:39 +0000
Message-ID: <339370.c2518578531@nixpkgs.nixlore.dev>
In-Reply-To: <339370@nixpkgs.nixlore.dev>
References: <339370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339370#issuecomment-2518578531
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 339370`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- beatsabermodmanager

Build log
```
beatsabermodmanager> Running phase: configurePhase
beatsabermodmanager> Executing dotnetConfigureHook
beatsabermodmanager>   Determining projects to restore...
beatsabermodmanager> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 6.0.36) [/build/source/BeatSaberModManager/BeatSaberModManager.csproj]
beatsabermodmanager> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 8.0.11 ] [/build/source/BeatSaberModManager/BeatSaberModManager.csproj]
beatsabermodmanager> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-x64 with version (= 6.0.36) [/build/source/BeatSaberModManager/BeatSaberModManager.csproj]
beatsabermodmanager> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 8.0.11 ] [/build/source/BeatSaberModManager/BeatSaberModManager.csproj]
beatsabermodmanager> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 6.0.36) [/build/source/BeatSaberModManager/BeatSaberModManager.csproj]
beatsabermodmanager> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 8.0.11 ] [/build/source/BeatSaberModManager/BeatSaberModManager.csproj]
beatsabermodmanager> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 6.0.36) [/build/source/BeatSaberModManager/BeatSaberModManager.csproj]
beatsabermodmanager> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 8.0.11 ] [/build/source/BeatSaberModManager/BeatSaberModManager.csproj]
beatsabermodmanager> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-x64 with version (= 6.0.36) [/build/source/BeatSaberModManager/BeatSaberModManager.csproj]
beatsabermodmanager> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 8.0.11 ] [/build/source/BeatSaberModManager/BeatSaberModManager.csproj]
beatsabermodmanager>   Failed to restore /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj (in 527 ms).
beatsabermodmanager>   Restored /build/source/BeatSaberModManager/BeatSaberModManager.csproj (in 12.51 sec).
```
