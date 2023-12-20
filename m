From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.39.10 -> 1.39.11
Date: Wed, 20 Dec 2023 09:13:57 +0000
Message-ID: <275597.c1864116566@nixpkgs.nixlore.dev>
In-Reply-To: <275597@nixpkgs.nixlore.dev>
References: <275597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275597#issuecomment-1864116566
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with
```
Fixing up native binaries...
Found binary: /build/tmp.8yQC5zPDmh/.nuget/packages/microsoft.netcore.app.runtime.linux-x64/6.0.25/runtimes/linux-x64/native/createdump, fixing it up...
Finished dotnetConfigureHook
configurePhase completed in 33 seconds
Running phase: buildPhase
Executing dotnetBuildHook
MSBuild version 17.3.2+561848881 for .NET
CSC : error CS1617: Invalid option '12.0' for /langversion. Use '/langversion:?' to list supported values. [/build/source/src/OmniSharp.Abstractions/OmniSharp.Abstractions.csproj]

Build FAILED.

CSC : error CS1617: Invalid option '12.0' for /langversion. Use '/langversion:?' to list supported values. [/build/source/src/OmniSharp.Abstractions/OmniSharp.Abstractions.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:00:02.97
```
