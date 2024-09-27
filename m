From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: 9.0.0-preview.7 -> 9.0.0-rc.1
Date: Fri, 27 Sep 2024 02:04:30 +0000
Message-ID: <342299.c2378263002@nixpkgs.nixlore.dev>
In-Reply-To: <342299@nixpkgs.nixlore.dev>
References: <342299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342299#issuecomment-2378263002
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@corngood I've been running into the following on a project of mine after this update, have you run into the same?~~

```console
[ggg@sora:~/Git/GGG-KILLER/Loretta]$ dotnet restore -v diag
/nix/store/pdjbc8jfjp6y95i23lnd87wn0s4ddprv-dotnet-core-combined/sdk/9.0.100-preview.7.24407.12/MSBuild.dll -nologo -distributedlogger:Microsoft.DotNet.Tools.MSBuild.MSBuildLogger,/nix/store/1k6xg0qsjm49z35zdk94q2rfrgr2hlma-dotnet-sdk-9.0.100-rc.1.24452.12/sdk/9.0.100-rc.1.24452.12/dotnet.dll*Microsoft.DotNet.Tools.MSBuild.MSBuildForwardingLogger,/nix/store/1k6xg0qsjm49z35zdk94q2rfrgr2hlma-dotnet-sdk-9.0.100-rc.1.24452.12/sdk/9.0.100-rc.1.24452.12/dotnet.dll -maxcpucount -target:Restore -tlp:default=auto -verbosity:m -verbosity:diag ./Loretta.sln

Restore failed in 4.6s
```

~~I've tested using a Dev Container and it work there, so it seems to be something on our NixOS version.~~

**Update:** got fixed after updating my flake for some reason.
