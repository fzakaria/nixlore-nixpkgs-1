From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Mon, 15 Apr 2024 13:48:42 +0000
Message-ID: <286134.c2056909108@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#issuecomment-2056909108
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggested this before, but I think we could use the NuGet packages to get information from the packages that are in the project and manage them in a smarter way.

Yeah, that would be great if possible.  However I've seen some pretty crazy shit in msbuild projects (mostly sdk/runtime related ones to be fair) where nuget is called from custom targets in order to restore specific packages, etc.

> If it's something we offer in the binary releases, we should have feature parity with it for the source build in my opinion.

So that means we need to build `Microsoft.NETCore.App.Runtime.win-x64` et al from source on all nix platforms.  I'll give the cross build another try at some point.
