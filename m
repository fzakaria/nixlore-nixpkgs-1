From: "BuyMyMojo" <BuyMyMojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Couldn't find a valid ICU package installed on the system
Date: Mon, 31 Mar 2025 20:11:52 +0000
Message-ID: <393332.c2767290429@nixpkgs.nixlore.dev>
In-Reply-To: <393332@nixpkgs.nixlore.dev>
References: <393332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393332#issuecomment-2767290429
X-GitHub-Login: BuyMyMojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No errors with dotnet --info:

 log:
```bash
buymymojo@nixos /home/buymymojo > dotnet --info                                                                                                                                                                                 07:01
.NET SDK:
 Version:           8.0.310
 Commit:            f98142475d
 Workload version:  8.0.300-manifests.20e9918b
 MSBuild version:   17.10.21+0e18be81c

Runtime Environment:
 OS Name:     nixos
 OS Version:  24.11
 OS Platform: Linux
 RID:         linux-x64
 Base Path:   /nix/store/pvwckmjs4m9h0bs26shd1pvyg8p05k8p-dotnet-sdk-8.0.310/share/dotnet/sdk/8.0.310/

.NET workloads installed:
There are no installed workloads to display.

Host:
  Version:      8.0.14
  Architecture: x64
  Commit:       1584e49360

.NET SDKs installed:
  8.0.310 [/nix/store/pvwckmjs4m9h0bs26shd1pvyg8p05k8p-dotnet-sdk-8.0.310/share/dotnet/sdk]

.NET runtimes installed:
  Microsoft.AspNetCore.App 8.0.14 [/nix/store/pvwckmjs4m9h0bs26shd1pvyg8p05k8p-dotnet-sdk-8.0.310/share/dotnet/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 8.0.14 [/nix/store/pvwckmjs4m9h0bs26shd1pvyg8p05k8p-dotnet-sdk-8.0.310/share/dotnet/shared/Microsoft.NETCore.App]

Other architectures found:
  None

Environment variables:
  Not set

global.json file:
  Not found
```
[[LD_DEBUG godot output]](https://gist.githubusercontent.com/BuyMyMojo/5556fcc26479df55d5a732aecadbaddd/raw/334859d16362034f37c40898fb18381e33e9c8e7/LD_DEBUG_godot4-mono.log) [[Archive]](https://web.archive.org/web/20250331201046/https://gist.githubusercontent.com/BuyMyMojo/5556fcc26479df55d5a732aecadbaddd/raw/334859d16362034f37c40898fb18381e33e9c8e7/LD_DEBUG_godot4-mono.log)

[[strace godot output]](https://gist.githubusercontent.com/BuyMyMojo/5556fcc26479df55d5a732aecadbaddd/raw/334859d16362034f37c40898fb18381e33e9c8e7/strace_godot4-mono.log) [[Archive]](https://web.archive.org/web/20250331201116/https://gist.githubusercontent.com/BuyMyMojo/5556fcc26479df55d5a732aecadbaddd/raw/334859d16362034f37c40898fb18381e33e9c8e7/strace_godot4-mono.log)
