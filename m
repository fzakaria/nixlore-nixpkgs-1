From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsautocomplete: 0.64.1 -> 0.66.1
Date: Tue, 17 Oct 2023 07:48:28 +0000
Message-ID: <261585.r1681606681@nixpkgs.nixlore.dev>
In-Reply-To: <261585@nixpkgs.nixlore.dev>
References: <261585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261585#pullrequestreview-1681606681
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. 🥳 

Build Result: 
```
Build succeeded.

/build/tmp.GwAMiTB6Li/.nuget/packages/microsoft.build.tasks.git/1.1.1/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory '/build/source/src/FsAutoComplete.Core'. [/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj::TargetFramework=net6.0]
/build/tmp.GwAMiTB6Li/.nuget/packages/microsoft.build.tasks.git/1.1.1/build/Microsoft.Build.Tasks.Git.targets(48,5): warning : Unable to locate repository with working directory that contains directory '/build/source/src/FsAutoComplete.Core'. [/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj::TargetFramework=net6.0]
/build/tmp.GwAMiTB6Li/.nuget/packages/microsoft.sourcelink.common/1.1.1/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/build/source/src/FsAutoComplete.Core/FsAutoComplete.Core.fsproj::TargetFramework=net6.0]
/build/tmp.GwAMiTB6Li/.nuget/packages/microsoft.build.tasks.git/1.1.1/build/Microsoft.Build.Tasks.Git.targets(25,5): warning : Unable to locate repository with working directory that contains directory '/build/source/src/FsAutoComplete'. [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/tmp.GwAMiTB6Li/.nuget/packages/microsoft.build.tasks.git/1.1.1/build/Microsoft.Build.Tasks.Git.targets(48,5): warning : Unable to locate repository with working directory that contains directory '/build/source/src/FsAutoComplete'. [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
/build/tmp.GwAMiTB6Li/.nuget/packages/microsoft.sourcelink.common/1.1.1/build/Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty. [/build/source/src/FsAutoComplete/FsAutoComplete.fsproj]
    6 Warning(s)
    0 Error(s)
```

Result of nixpkgs review:
```
1 package built:
fsautocomplete
```

Reviewed-by: MikaelFangel <MikaelFangel@users.noreply.github.com>
