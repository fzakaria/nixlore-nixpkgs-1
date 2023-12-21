From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.39.10 -> 1.39.11
Date: Thu, 21 Dec 2023 13:07:15 +0000
Message-ID: <275597.c1866213310@nixpkgs.nixlore.dev>
In-Reply-To: <275597@nixpkgs.nixlore.dev>
References: <275597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275597#issuecomment-1866213310
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/corngood/nixpkgs/tree/omnisharp-roslyn

This is a fork of your PR with a fix for the xq error (https://github.com/corngood/nixpkgs/commit/f62972a5191a9bd33d526857cc4a4bd9009f098a)

I've also included the upgraded deps in the upgrade commit, but it still fails to build with 

```
/nix/store/gm3ak3vgrx8qik40cnw28056i38hajsb-dotnet-sdk-8.0.100/sdk/8.0.100/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): error NETSDK1005: Assets file '/build/source/bin/obj/OmniSharp.Stdio.Driver/project.assets.json' doesn't have a target for 'net8.0'. Ensure that restore has run and that you have included 'net8.0' in the TargetFrameworks for your project. [/build/source/src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj::TargetFramework=net8.0]
```

I'm just looking at that now.
