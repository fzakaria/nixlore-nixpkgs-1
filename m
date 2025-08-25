From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Mon, 25 Aug 2025 20:31:37 +0000
Message-ID: <326335.c3221650680@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-3221650680
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dotnet/msbuild still supports net472

Does it actually though, on all platforms?  If you build networkminer with `dotnet msbuild` you get:

```
/nix/store/wvyja11ng91spxdk54fqlziy5ra6i309-dotnet-sdk-8.0.413/share/dotnet/sdk/8.0.413/Microsoft.Common.CurrentVersion.targets(1259,5): error MSB3644: The reference assemblies for .NETFramework,Version=v4.8 were not found. To resolve this, install the Developer Pack (SDK/Targeting Pack) for this framework version or retarget your application. You can download .NET Framework Developer Packs at https://aka.ms/msbuild/developerpacks [/build/source/WinPCapWrapper/NetworkWrapper.csproj]
```

Is it possible to satisfy this with reference assemblies from mono or something?
