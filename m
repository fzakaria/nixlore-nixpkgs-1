From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicep: 0.32.4 -> 0.33.93
Date: Sun, 09 Feb 2025 16:32:47 +0000
Message-ID: <376909.c2646389116@nixpkgs.nixlore.dev>
In-Reply-To: <376909@nixpkgs.nixlore.dev>
References: <376909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376909#issuecomment-2646389116
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376909`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bicep

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bicep

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- bicep

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- bicep
```bash
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Executing dotnetConfigureHook
  Determining projects to restore...
  Restored /build/source/src/Bicep.Local.Extension/Bicep.Local.Extension.csproj (in 526 ms).
  Restored /build/source/src/Bicep.IO/Bicep.IO.csproj (in 526 ms).
  Restored /build/source/src/Bicep.Core/Bicep.Core.csproj (in 934 ms).
  Restored /build/source/src/Bicep.Decompiler/Bicep.Decompiler.csproj (in 939 ms).
  Restored /build/source/src/Bicep.Local.Deploy/Bicep.Local.Deploy.csproj (in 976 ms).
  Restored /build/source/src/Bicep.Cli/Bicep.Cli.csproj (in 992 ms).
  Determining projects to restore...
  Restored /build/source/src/Bicep.Cli.UnitTests/Bicep.Cli.UnitTests.csproj (in 1.52 sec).
  6 of 7 projects are up-to-date for restore.
Finished dotnetConfigureHook
Running phase: buildPhase
Executing dotnetBuildHook
/build/nuget.O6T4GE/fallback/grpc.tools/2.69.0/build/_protobuf/Google.Protobuf.Tools.targets(291,5): error MSB6006: "/build/nuget.O6T4GE/fallback/grpc.tools/2.69.0/tools/linux_arm64/protoc" exited >
/build/nuget.O6T4GE/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory '/bu>
/build/nuget.O6T4GE/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is >
  Bicep.IO -> /build/source/src/Bicep.IO/bin/Release/net8.0/linux-arm64/Azure.Bicep.IO.dll
/build/nuget.O6T4GE/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory '/bu>
/build/nuget.O6T4GE/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is >
  Bicep.Core -> /build/source/src/Bicep.Core/bin/Release/net8.0/linux-arm64/Azure.Bicep.Core.dll
/build/nuget.O6T4GE/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory '/bu>
/build/nuget.O6T4GE/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is >
  Bicep.Decompiler -> /build/source/src/Bicep.Decompiler/bin/Release/net8.0/linux-arm64/Azure.Bicep.Decompiler.dll

Build FAILED.

/build/nuget.O6T4GE/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory '/bu>
/build/nuget.O6T4GE/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is >
/build/nuget.O6T4GE/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory '/bu>
/build/nuget.O6T4GE/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is >
/build/nuget.O6T4GE/fallback/microsoft.build.tasks.git/8.0.0/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory '/bu>
/build/nuget.O6T4GE/fallback/microsoft.sourcelink.common/8.0.0/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is >
/build/nuget.O6T4GE/fallback/grpc.tools/2.69.0/build/_protobuf/Google.Protobuf.Tools.targets(291,5): error MSB6006: "/build/nuget.O6T4GE/fallback/grpc.tools/2.69.0/tools/linux_arm64/protoc" exited >
    6 Warning(s)
    1 Error(s)

Time Elapsed 00:00:24.36
