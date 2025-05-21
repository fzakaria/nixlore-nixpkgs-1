From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: may 2025 releases
Date: Wed, 21 May 2025 21:05:52 +0000
Message-ID: <407447.c2899231657@nixpkgs.nixlore.dev>
In-Reply-To: <407447@nixpkgs.nixlore.dev>
References: <407447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407447#issuecomment-2899231657
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407447`
Commit: `f807acd53b0d5013b2091a3f7c54869c51ae856d`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- eddie
- python312Packages.pythonnet
- python312Packages.pythonnet.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist

  :x: 1 package failed to build:

- github-runner

  :white_check_mark: 212 packages built:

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
- grayjay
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
- nexusmods-app
- nexusmods-app-unfree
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
- tone
- torrentstream
- upgrade-assistant
- v2rayn
- vrcadvert
- vrcx
- vscode-extensions.ms-azuretools.vscode-bicep
- whisparr
- windmill
- wiseunpacker
- xivlauncher
- yafc-ce

---

Error logs: `x86_64-linux`

github-runner
<pre>  Passed GitHub.Runner.Common.Tests.Worker.IssueMatcherL0.Config_Validate_Message_AllowedInFirstPattern [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Util.StringUtilL0.FormatAlwaysCallsFormat [10 ms]
  Passed GitHub.Runner.Common.Tests.Util.StringUtilL0.ConvertNullOrEmptryStringToBool [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Util.StringUtilL0.SanitizeUserAgentHeader(input: "()()", expected: "[][]") [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Util.StringUtilL0.SanitizeUserAgentHeader(input: "", expected: "") [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Util.StringUtilL0.SanitizeUserAgentHeader(input: "()((.", expected: "[][[.") [< 1 ms]
[xUnit.net 00:00:10.88]   Finished:    Test
  Passed GitHub.Runner.Common.Tests.Util.StringUtilL0.SanitizeUserAgentHeader(input: "  Liquorix kernel OS Description is poorly formatt"···, expected: "Liquorix kernel OS Description is poorly formatted"···) [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Util.StringUtilL0.SanitizeUserAgentHeader(input: "(())", expected: "[[]]") [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Util.StringUtilL0.SanitizeUserAgentHeader(input: "Liquorix kernel OS Description is poorly formatted"···, expected: "Liquorix kernel OS Description is poorly formatted"···) [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Util.StringUtilL0.ConvertStringToBool [< 1 ms]
  Passed GitHub.Runner.Common.Tests.Util.StringUtilL0.FormatHandlesFormatException [1 ms]
  Passed GitHub.Runner.Common.Tests.Util.StringUtilL0.ConvertNullOrEmptryStringToDefaultBool [6 ms]
  Passed GitHub.Runner.Common.Tests.Util.StringUtilL0.FormatUsesInvariantCulture [< 1 ms]

Test Run Failed.
Total tests: 639
     Passed: 638
     Failed: 1
 Total time: 12.0236 Seconds</pre>
