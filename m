From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] xivlauncher: 1.0.8 -> 1.0.9
Date: Thu, 27 Jun 2024 23:22:53 +0000
Message-ID: <323028.c2195820241@nixpkgs.nixlore.dev>
In-Reply-To: <323028@nixpkgs.nixlore.dev>
References: <323028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323028#issuecomment-2195820241
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review fails:

```
XIVLauncher>   Determining projects to restore...
XIVLauncher> /build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 6.0.30)
XIVLauncher> /build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 6.0.31 ]
XIVLauncher> /build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-x64 with version (= 6.0.30)
XIVLauncher> /build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 6.0.31 ]
XIVLauncher> /build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 6.0.30)
XIVLauncher> /build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 6.0.31 ]
XIVLauncher> /build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 6.0.30)
XIVLauncher> /build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 6.0.31 ]
XIVLauncher> /build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-x64 with version (= 6.0.30)
XIVLauncher> /build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj : error NU1102:   - Found 2 version(s) in nugetSource [ Nearest version: 6.0.31 ]
XIVLauncher>   Failed to restore /build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj (in 6.66 sec).
```

I will try to fix this, presumably the deps just need regenerating from release-24.05, but it'll take me a sec.
