From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: June 2025 releases
Date: Thu, 12 Jun 2025 23:15:45 +0000
Message-ID: <415968.c2968410480@nixpkgs.nixlore.dev>
In-Reply-To: <415968@nixpkgs.nixlore.dev>
References: <415968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415968#issuecomment-2968410480
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415968`
Commit: `116e5adfc990ad9921d42857876d039301f0dd56`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- eddie
- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist

  :x: 5 packages failed to build:

- github-runner
- grayjay
- nexusmods-app
- nexusmods-app-unfree
- windmill

  :white_check_mark: 210 packages built:

- ArchiSteamFarm
- alcom
- alttpr-opentracker
- am2rlauncher
- audiothekar
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia-ilspy
- avdump3
- azure-artifacts-credprovider
- azure-functions-core-tools
- bicep
- bicep-lsp
- bililiverecorder
- blendfarm
- bms-to-osu
- boogie (dotnetPackages.Boogie)
- bs-manager
- btcpayserver
- btcpayserver-altcoins
- bump-my-version (python312Packages.bump-my-version)
- bump-my-version.dist (python312Packages.bump-my-version.dist)
- cavalier
- celeste64
- certdump
- clps2c-compiler
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- denaro
- dependency-track
- depotdownloader
- discordchatexporter-cli
- discordchatexporter-desktop
- docfx
- dotnet-aspnetcore (dotnet-aspnetcore_8, dotnetCorePackages.aspnetcore_8_0, dotnetCorePackages.dotnet_8.aspnetcore)
- dotnet-aspnetcore.man (dotnet-aspnetcore_8.man, dotnetCorePackages.aspnetcore_8_0.man, dotnetCorePackages.dotnet_8.aspnetcore.man)
- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-aspnetcore_9 (dotnetCorePackages.aspnetcore_9_0, dotnetCorePackages.dotnet_9.aspnetcore)
- dotnet-aspnetcore_9.man (dotnetCorePackages.aspnetcore_9_0.man, dotnetCorePackages.dotnet_9.aspnetcore.man)
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime (dotnet-runtime_8, dotnetCorePackages.dotnet_8.runtime, dotnetCorePackages.runtime_8_0)
- dotnet-runtime.man (dotnet-runtime_8.man, dotnetCorePackages.dotnet_8.runtime.man, dotnetCorePackages.runtime_8_0.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-runtime_9 (dotnetCorePackages.dotnet_9.runtime, dotnetCorePackages.runtime_9_0)
- dotnet-runtime_9.man (dotnetCorePackages.dotnet_9.runtime.man, dotnetCorePackages.runtime_9_0.man)
- dotnet-sdk (dotnet-sdk_8, dotnetCorePackages.sdk_8_0, dotnetCorePackages.sdk_8_0_4xx)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- dotnet-sdk_9 (dotnetCorePackages.sdk_9_0, dotnetCorePackages.sdk_9_0_2xx)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.sdk_8_0_1xx (dotnetCorePackages.dotnet_8.sdk)
- dotnetCorePackages.sdk_8_0_1xx.man (dotnetCorePackages.dotnet_8.sdk.man)
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.sdk_9_0_1xx (dotnetCorePackages.dotnet_9.sdk)
- dotnetCorePackages.sdk_9_0_1xx.man (dotnetCorePackages.dotnet_9.sdk.man)
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.man
- dotnetCorePackages.generate-dotnet-sdk
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_1xx-bin)
- dotnetCorePackages.sdk_8_0-bin (dotnetCorePackages.sdk_8_0_4xx-bin)
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_8_0_3xx
- dotnetCorePackages.sdk_8_0_3xx-bin
- dotnetCorePackages.sdk_9_0-bin (dotnetCorePackages.sdk_9_0_3xx-bin)
- dotnetCorePackages.sdk_9_0_1xx-bin
- dotnetCorePackages.sdk_9_0_2xx-bin
- dotnetCorePackages.sdk_9_0_3xx
- fable
- famistudio
- fantomas
- formula
- fsautocomplete
- galaxy-buds-client
- garnet
- gh-gei
- git-credential-manager
- gitversion
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_4.godot-mono, godot_4-mono, godot_4_4-mono)
- godot-mono.debug (godotPackages.godot-mono.debug, godotPackages_4.godot-mono.debug, godotPackages_4_4.godot-mono.debug, godot_4-mono.debug, godot_4_4-mono.debug)
- godot-mono.man (godotPackages.godot-mono.man, godotPackages_4.godot-mono.man, godotPackages_4_4.godot-mono.man, godot_4-mono.man, godot_4_4-mono.man)
- godot3-mono
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-headless.dev
- godot3-mono-headless.man
- godot3-mono-server
- godot3-mono.dev
- godot3-mono.man
- godotPackages.export-template-mono (godotPackages_4.export-template-mono, godotPackages_4_4.export-template-mono)
- godotPackages.export-template-mono.debug (godotPackages_4.export-template-mono.debug, godotPackages_4_4.export-template-mono.debug)
- godotPackages_4_3.export-template-mono
- godotPackages_4_3.export-template-mono.debug
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_3-mono.debug (godotPackages_4_3.godot-mono.debug)
- godot_4_3-mono.man (godotPackages_4_3.godot-mono.man)
- hedgemodmanager
- ilspycmd
- imewlconverter
- inklecate
- jackett
- jellyfin
- jetbrains.clion
- jetbrains.rider
- juniper
- kavita
- knossosnet
- kryptor
- libation
- liborbispkg-pkgtool
- lidarr
- lubelogger
- lumafly
- marksman
- mesen
- min-ed-launcher
- mqttmultimeter
- msbuild-structured-log-viewer
- msgraph-cli
- n-m3u8dl-re
- naps2
- nbxplorer
- netcoredbg
- obj2tiles
- omnisharp-roslyn
- opentabletdriver
- openutau
- osu-lazer
- pablodraw
- patchcil
- pbm
- pinta
- pre-commit
- pre-commit.dist
- prowlarr
- ps2patchelf
- ps3-disc-dumper
- pupdate
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python313Packages.bump-my-version
- python313Packages.bump-my-version.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- qbittorrent-cli
- radarr
- readarr
- recyclarr
- renode
- renode-unstable
- retrospy
- rockstarlang
- roslyn-ls
- ryubing
- ryujinx
- rzls
- scarab
- seq-cli
- skeditor
- slskd
- smtp4dev
- sonarr
- sourcegit
- space-station-14-launcher
- tagger
- technitium-dns-server
- technitium-dns-server-library
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.nuget-deps.derivation
- tests.dotnet.nuget-deps.json-file
- tests.dotnet.nuget-deps.list
- tests.dotnet.nuget-deps.nix-file
- tests.dotnet.nuget-deps.null
- tests.dotnet.project-references
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.structured-attrs.no-structured-attrs
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.without-fallback
- tests.writers.simple.fsharpNoNugetDeps
- tkmm
- tone
- torrentstream
- upgrade-assistant
- v2rayn
- vrcadvert
- vrcx
- vscode-extensions.ms-azuretools.vscode-bicep
- whisparr
- wiseunpacker
- xivlauncher
- yafc-ce

---

Error logs: `x86_64-linux`

github-runner
<pre>  Passed GitHub.Runner.Common.Tests.Worker.IssueMatcherL0.Matcher_MultiplePatterns_DefaultSeverityNotice [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Worker.IssueMatcherL0.Matcher_SinglePattern_DefaultSeverity [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Worker.IssueMatcherL0.Matcher_MultiplePatterns_DefaultSeverity [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Worker.IssueMatcherL0.Matcher_SetsOwner [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Worker.IssueMatcherL0.Matcher_MultiplePatterns_NonLoop_DoesNotLoop [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Worker.IssueMatcherL0.Config_Validate_PropertyOutOfRange [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Worker.IssueMatcherL0.Matcher_SinglePattern_ExtractsProperties [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Worker.IssueMatcherL0.Config_Validate_Message_AllowedInFirstPattern [< 1 ms]
  Passed GitHub.Runner.Common.Tests.ServiceInterfacesL0.WorkerInterfacesSpecifyDefaultImplementation [5 ms]
  Passed GitHub.Runner.Common.Tests.ServiceInterfacesL0.RunnerInterfacesSpecifyDefaultImplementation [1 ms]
[xUnit.net 00:00:13.91]   Finished:    Test
  Passed GitHub.Runner.Common.Tests.ServiceInterfacesL0.CommonInterfacesSpecifyDefaultImplementation [2 ms]
  Passed GitHub.Runner.Common.Tests.Worker.SnapshotOperationProviderL0.CreateSnapshotRequestAsync(shouldSnapshotDirectoryAlreadyExist: True) [6 ms]
  Passed GitHub.Runner.Common.Tests.Worker.SnapshotOperationProviderL0.CreateSnapshotRequestAsync(shouldSnapshotDirectoryAlreadyExist: False) [1 ms]

Test Run Failed.
Total tests: 669
     Passed: 668
     Failed: 1
 Total time: 14.8943 Seconds</pre>

grayjay
<pre>/build/source/FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.6 ] [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
/build/source/FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 8.0.17) [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
/build/source/FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.6 ] [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
/build/source/FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 8.0.17) [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
/build/source/FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.6 ] [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
/build/source/FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-x64 with version (= 8.0.17) [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
/build/source/FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.6 ] [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
/build/source/Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-x64 with version (= 8.0.17) [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
/build/source/Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.6 ] [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
/build/source/Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 8.0.17) [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
/build/source/Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.6 ] [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
/build/source/Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 8.0.17) [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
/build/source/Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.6 ] [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
/build/source/Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-x64 with version (= 8.0.17) [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
/build/source/Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj : error NU1102:   - Found 2 version(s) in _nix [ Nearest version: 9.0.6 ] [/build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj]
  Failed to restore /build/source/FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj (in 104 ms).
  Restored /build/source/SyncServer/SyncShared/SyncShared.csproj (in 104 ms).
  Restored /build/source/SyncServer/SyncClient/SyncClient.csproj (in 144 ms).
  Failed to restore /build/source/Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj (in 151 ms).
  Restored /build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj (in 152 ms).</pre>

nexusmods-app
<pre>[xUnit.net 00:00:00.22]       Requires Human Interaction
[xUnit.net 00:00:00.23]   Finished:    NexusMods.Networking.Steam.Tests
  Skipped NexusMods.Networking.Steam.Tests.BasicApiTests.CanGetProductInfo [1 ms]

Test Run Successful.
Total tests: 1
    Skipped: 1
 Total time: 0.6579 Seconds
Test run for /build/NexusMods.App/tests/NexusMods.Networking.GitHub.Tests/bin/Release/net9.0/NexusMods.Networking.GitHub.Tests.dll (.NETCoreApp,Version=v9.0)
VSTest version 17.13.0 (x64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
[xUnit.net 00:00:00.00] xUnit.net VSTest Adapter v2.8.2+699d445a1a (64-bit .NET 9.0.6)
[xUnit.net 00:00:00.07]   Discovering: NexusMods.Networking.GitHub.Tests
[xUnit.net 00:00:00.11]   Discovered:  NexusMods.Networking.GitHub.Tests
[xUnit.net 00:00:00.11]   Starting:    NexusMods.Networking.GitHub.Tests
[xUnit.net 00:00:00.19]   Finished:    NexusMods.Networking.GitHub.Tests
No test matches the given testcase filter `Category!=Disabled&FlakeyTest!=True&RequiresNetworking!=True&FullyQualifiedName!=NexusMods.DataModel.SchemaVersions.Tests.LegacyDatabaseSupportTests.TestDatabase&FullyQualifiedName!=NexusMods.DataModel.SchemaVersions.Tests.MigrationSpecificTests.TestsFor_0...` in /build/NexusMods.App/tests/NexusMods.Networking.GitHub.Tests/bin/Release/net9.0/NexusMods.Networking.GitHub.Tests.dll
</pre>

nexusmods-app-unfree
<pre>[xUnit.net 00:00:00.19]       Requires Human Interaction
[xUnit.net 00:00:00.19]   Finished:    NexusMods.Networking.Steam.Tests
  Skipped NexusMods.Networking.Steam.Tests.BasicApiTests.CanGetProductInfo [1 ms]

Test Run Successful.
Total tests: 1
    Skipped: 1
 Total time: 0.6219 Seconds
Test run for /build/NexusMods.App/tests/NexusMods.Networking.GitHub.Tests/bin/Release/net9.0/NexusMods.Networking.GitHub.Tests.dll (.NETCoreApp,Version=v9.0)
VSTest version 17.13.0 (x64)

Starting test execution, please wait...
A total of 1 test files matched the specified pattern.
[xUnit.net 00:00:00.00] xUnit.net VSTest Adapter v2.8.2+699d445a1a (64-bit .NET 9.0.6)
[xUnit.net 00:00:00.06]   Discovering: NexusMods.Networking.GitHub.Tests
[xUnit.net 00:00:00.09]   Discovered:  NexusMods.Networking.GitHub.Tests
[xUnit.net 00:00:00.10]   Starting:    NexusMods.Networking.GitHub.Tests
[xUnit.net 00:00:00.16]   Finished:    NexusMods.Networking.GitHub.Tests
No test matches the given testcase filter `Category!=Disabled&FlakeyTest!=True&RequiresNetworking!=True&FullyQualifiedName!=NexusMods.DataModel.SchemaVersions.Tests.LegacyDatabaseSupportTests.TestDatabase&FullyQualifiedName!=NexusMods.DataModel.SchemaVersions.Tests.MigrationSpecificTests.TestsFor_0...` in /build/NexusMods.App/tests/NexusMods.Networking.GitHub.Tests/bin/Release/net9.0/NexusMods.Networking.GitHub.Tests.dll
</pre>
