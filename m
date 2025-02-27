From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: add 10.0 preview.1 packages
Date: Thu, 27 Feb 2025 03:42:07 +0000
Message-ID: <385259.c2686776019@nixpkgs.nixlore.dev>
In-Reply-To: <385259@nixpkgs.nixlore.dev>
References: <385259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385259#issuecomment-2686776019
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the source build now needs libssl:
```
/build/dotnet-10.0.0-preview.1.25080.5/.dotnet/sdk/10.0.100-preview.1.25121.1/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.CrossGen.targets(467,5): error : No usable version of libssl was found [/build/dotnet-10.0.0-preview.1.25080.5/src/runtime/src/coreclr/tools/aot/ILCompiler/ILCompiler_inbuild.csproj]
```
