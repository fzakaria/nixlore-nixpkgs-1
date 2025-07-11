From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: july 2025 updates for dotnet 8/9
Date: Fri, 11 Jul 2025 19:29:40 +0000
Message-ID: <424312.c3063519120@nixpkgs.nixlore.dev>
In-Reply-To: <424312@nixpkgs.nixlore.dev>
References: <424312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424312#issuecomment-3063519120
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424312`
Commit: `93a23fe32c0d6fe8960da2cb65a1315ac20cc175`

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- alcom
- avalonia
- certdump
- kryptor
- pablodraw

  :x: 2 packages failed to build:

- discordchatexporter-cli
- knossosnet

  :white_check_mark: 108 packages built:

- ArchiSteamFarm
- autoPatchcilHook
- avalonia-ilspy
- azure-functions-core-tools
- bicep
- bicep-lsp
- bililiverecorder
- blendfarm
- bms-to-osu
- boogie
- btcpayserver
- btcpayserver-altcoins
- clps2c-compiler
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- dependency-track
- depotdownloader
- docfx
- dotnet-aspnetcore
- dotnet-aspnetcore.man
- dotnet-aspnetcore_9
- dotnet-aspnetcore_9.man
- dotnet-ef
- dotnet-outdated
- dotnet-repl
- dotnet-runtime
- dotnet-runtime.man
- dotnet-runtime_9
- dotnet-runtime_9.man
- dotnet-sdk
- dotnet-sdk_9
- dotnetCorePackages.aspnetcore_8_0-bin
- dotnetCorePackages.aspnetcore_9_0-bin
- dotnetCorePackages.dotnet_8.sdk
- dotnetCorePackages.dotnet_8.sdk.man
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_8.vmr.man
- dotnetCorePackages.dotnet_9.sdk
- dotnetCorePackages.dotnet_9.sdk.man
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.dotnet_9.vmr.man
- dotnetCorePackages.runtime_8_0-bin
- dotnetCorePackages.runtime_9_0-bin
- dotnetCorePackages.sdk_8_0-bin
- dotnetCorePackages.sdk_8_0_1xx-bin
- dotnetCorePackages.sdk_8_0_3xx
- dotnetCorePackages.sdk_8_0_3xx-bin
- dotnetCorePackages.sdk_9_0-bin
- dotnetCorePackages.sdk_9_0_1xx-bin
- famistudio
- fantomas
- formula
- fsautocomplete
- garnet
- gh-gei
- git-credential-manager
- github-runner
- gitversion
- ilspycmd
- imewlconverter
- jackett
- jellyfin
- juniper
- libation
- liborbispkg-pkgtool
- lidarr
- lubelogger
- marksman
- mesen
- msbuild-structured-log-viewer
- msgraph-cli
- n-m3u8dl-re
- nbxplorer
- netcoredbg
- obj2tiles
- omnisharp-roslyn
- openutau
- patchcil
- pre-commit
- pre-commit.dist
- prowlarr
- ps2patchelf
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- radarr
- recyclarr
- rockstarlang
- roslyn-ls
- ryubing
- rzls
- seq-cli
- skeditor
- smtp4dev
- sonarr
- sourcegit
- tkmm
- tone
- torrentstream
- upgrade-assistant
- vrcadvert
- vscode-extensions.ms-azuretools.vscode-bicep
- whisparr
- wiseunpacker
- yafc-ce

---

Error logs: `aarch64-darwin`

discordchatexporter-cli
<pre>@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing dotnetConfigureHook
=========  Determining projects to restore...
  Restored /private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj (in 175 ms).
  Restored /private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Cli/DiscordChatExporter.Cli.csproj (in 176 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing dotnetBuildHook
==/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression "[MSBuild]::VersionLessThan('', 6.0)" cannot be evaluated. Version string was not in a correct format. [/private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]

Build FAILED.

/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(198,38): error MSB4184: The expression "[MSBuild]::VersionLessThan('', 6.0)" cannot be evaluated. Version string was not in a correct format. [/private/tmp/nix-build-discordchatexporter-cli-2.43.3.drv-0/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:00.64</pre>

knossosnet
<pre>/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]

Build FAILED.

/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: The "GenerateDepsFile" task failed unexpectedly. [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018: System.IO.IOException: The process cannot access the file '/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/bin/Release/net8.0/IonKiwi.lz4.deps.json' because it is being used by another process. [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Init(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Int64& fileLength, UnixFileMode& filePermissions) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Win32.SafeHandles.SafeFileHandle.Open(String fullPath, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, UnixFileMode openPermissions, Int64& fileLength, UnixFileMode& filePermissions, Boolean failForSymlink, Boolean& wasSymlink, Func`4 createOpenException) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.Strategies.OSFileStreamStrategy..ctor(String path, FileMode mode, FileAccess access, FileShare share, FileOptions options, Int64 preallocationSize, Nullable`1 unixCreateMode) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.FileStream..ctor(String path, FileMode mode, FileAccess access, FileShare share, Int32 bufferSize, FileOptions options, Int64 preallocationSize) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at System.IO.File.Create(String path) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.GenerateDepsFile.WriteDepsFile(String depsFilePath) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.NET.Build.Tasks.TaskBase.Execute() [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskExecutionHost.Execute() [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
/nix/store/ncdny497phkpbx73wyrqbcwg2pf99058-dotnet-sdk-8.0.412/share/dotnet/sdk/8.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(221,5): error MSB4018:    at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(TaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, TaskHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask) [/private/tmp/nix-build-knossosnet-1.3.1.drv-0/source/IonKiwi.lz4/IonKiwi.lz4.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:01.85</pre>
