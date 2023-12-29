From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: 2.2.0-961 -> 3.0.0-1018
Date: Fri, 29 Dec 2023 02:38:28 +0000
Message-ID: <277313.c1871686137@nixpkgs.nixlore.dev>
In-Reply-To: <277313@nixpkgs.nixlore.dev>
References: <277313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277313#issuecomment-1871686137
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails for me:

```
[ 23%] Compiling generrmsg/bin/generrmsg.dll
MSBuild version 17.8.3+195e7f5a3 for .NET
  Determining projects to restore...
/nix/store/gm3ak3vgrx8qik40cnw28056i38hajsb-dotnet-sdk-8.0.100/sdk/8.0.100/NuGet.targets(156,5): error : Unable to load the service index for source /api.nuget.org/v3/index.json. [/build/source/build/src/generrmsg/generrmsg.csproj]
/nix/store/gm3ak3vgrx8qik40cnw28056i38hajsb-dotnet-sdk-8.0.100/sdk/8.0.100/NuGet.targets(156,5): error :   Resource temporarily unavailable (api.nuget.org:443) [/build/source/build/src/generrmsg/generrmsg.csproj]
/nix/store/gm3ak3vgrx8qik40cnw28056i38hajsb-dotnet-sdk-8.0.100/sdk/8.0.100/NuGet.targets(156,5): error :   Resource temporarily unavailable [/build/source/build/src/generrmsg/generrmsg.csproj]

Build FAILED.
```
