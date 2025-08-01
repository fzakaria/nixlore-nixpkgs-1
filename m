From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordchatexporter-{cli,desktop}: update to 2.46
Date: Fri, 01 Aug 2025 08:40:23 +0000
Message-ID: <418085.c3143742660@nixpkgs.nixlore.dev>
In-Reply-To: <418085@nixpkgs.nixlore.dev>
References: <418085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418085#issuecomment-3143742660
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418085`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/16670433868

---
### `x86_64-linux`

  :x: 1 package failed to build:

- discordchatexporter-desktop

  :white_check_mark: 1 package built:

- discordchatexporter-cli

---

Error logs: `x86_64-linux`

discordchatexporter-desktop
<pre>  Restored /build/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj (in 384 ms).
  Restored /build/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj (in 449 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing dotnetBuildHook
  DiscordChatExporter.Core -> /build/source/DiscordChatExporter.Core/bin/Release/net9.0/DiscordChatExporter.Core.dll
  DiscordChatExporter.Gui -> /build/source/DiscordChatExporter.Gui/bin/Release/net9.0/linux-x64/DiscordChatExporter.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:21.55
Finished dotnetBuildHook
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing dotnetInstallHook
  DiscordChatExporter.Gui -> /nix/store/4adx8yqs7zlq4d364s8jkpm1gchbnylf-discordchatexporter-desktop-2.46/lib/discordchatexporter-desktop/
/build/source/DiscordChatExporter.Gui/DiscordChatExporter.Gui.csproj(36,60): error MSB4113: Specified condition "$(PublishMacOSBundle)" evaluates to "" instead of a boolean.</pre>

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- discordchatexporter-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- discordchatexporter-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- discordchatexporter-cli

---

Error logs: `aarch64-darwin`

discordchatexporter-cli
<pre>Executing dotnetConfigureHook
CSSM_ModuleLoad(): CSSMERR_DL_MDS_ERROR
CSSM_ModuleLoad(): CSSMERR_DL_MDS_ERROR
CSSM_ModuleLoad(): CSSMERR_DL_MDS_ERROR
  Determining projects to restore...
  Restored /nix/build/nix-build-discordchatexporter-cli-2.46.drv-5470-3315179872/source/DiscordChatExporter.Cli/DiscordChatExporter.Cli.csproj (in 146 ms).
  Restored /nix/build/nix-build-discordchatexporter-cli-2.46.drv-5470-3315179872/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj (in 144 ms).
Finished dotnetConfigureHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing dotnetBuildHook
/nix/store/z90l6m14g2gxj3mid37x6akks9zfkl93-dotnet-sdk-9.0.303/share/dotnet/sdk/9.0.303/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(201,38): error MSB4184: The expression "[MSBuild]::VersionLessThan('', 6.0)" cannot be evaluated. Version string was not in a correct format. [/nix/build/nix-build-discordchatexporter-cli-2.46.drv-5470-3315179872/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]

Build FAILED.

/nix/store/z90l6m14g2gxj3mid37x6akks9zfkl93-dotnet-sdk-9.0.303/share/dotnet/sdk/9.0.303/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(201,38): error MSB4184: The expression "[MSBuild]::VersionLessThan('', 6.0)" cannot be evaluated. Version string was not in a correct format. [/nix/build/nix-build-discordchatexporter-cli-2.46.drv-5470-3315179872/source/DiscordChatExporter.Core/DiscordChatExporter.Core.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:00.66</pre>
