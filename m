From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fsautocomplete
Date: Sat, 02 Dec 2023 15:58:33 +0000
Message-ID: <271704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271704
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `fsautocomplete`

### Build log
```
unpacking sources
unpacking source archive /nix/store/32ajl73cvwdfmanpfikmfc96bxfmwy2p-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
Executing dotnetConfigureHook
Tool 'paket' (version '8.0.0-alpha002') was restored. Available commands: paket
Tool 'dotnet-reportgenerator-globaltool' (version '5.0.2') was restored. Available commands: reportgenerator
Tool 'fantomas' (version '6.2.2') was restored. Available commands: fantomas

Restore was successful.
  Determining projects to restore...
  /nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/sh: line 1: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
  Paket version 8.0.0-alpha002+6339fce88f07b4d959d03b78330fdb5a6d936483
  Restoring /build/source/benchmarks/benchmarks.fsproj
  Restoring /build/source/build/build.fsproj
  Restoring /build/source/test/FsAutoComplete.Tests.Lsp/FsAutoComplete.Tests.Lsp.fsproj
  Restoring /build/source/test/OptionAnalyzer/OptionAnalyzer.fsproj
  Restoring /build/source/test/FsAutoComplete.DependencyManager.Dummy/FsAutoComplete.DependencyManager.Dummy.fsproj
  Restoring /build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj
  Restoring /build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj
  Restoring /build/source/src/FsAutoComplete/FsAutoComplete.fsproj
  Starting full restore process.
  Total time taken: 3 seconds
  /nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/sh: line 1: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
  Paket version 8.0.0-alpha002+6339fce88f07b4d959d03b78330fdb5a6d936483
  The last full restore is still up to date. Nothing left to do.
  Total time taken: 0 milliseconds
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 6.0.25)
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ]
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-x64 with version (= 6.0.25)
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ]
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 6.0.25)
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ]
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 6.0.25)
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ]
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-x64 with version (= 6.0.25)
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ]
/build/source/src/FsAutoComplete/FsAutoComplete.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs
  Failed to restore /build/source/src/FsAutoComplete/FsAutoComplete.fsproj (in 884 ms).
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 6.0.25) [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ] [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-x64 with version (= 6.0.25) [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ] [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 6.0.25) [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ] [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 6.0.25) [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ] [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-x64 with version (= 6.0.25) [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ] [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
  Failed to restore /build/source/src/FsAutoComplete.Logging/FsAutoComplete.Logging.fsproj (in 10 ms).
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 6.0.25) [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ] [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-x64 with version (= 6.0.25) [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ] [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 6.0.25) [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ] [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 6.0.25) [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ] [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-x64 with version (= 6.0.25) [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 7.0.14 ] [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj : error NU1102:   - Found 0 version(s) in /nix/store/ighiv2ngd0w1ccizg95y07kc5zzr5drr-dotnet-sdk-7.0.404/sdk/7.0.404/FSharp/library-packs [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
  Failed to restore /build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj (in 31 ms).
```
### Additional context

Seems to be broken from https://github.com/NixOS/nixpkgs/pull/269502.

### Notify maintainers

cc @kirillrdy @MikaelFangel

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20231129.e92039b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271704
