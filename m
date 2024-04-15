From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Mon, 15 Apr 2024 13:33:56 +0000
Message-ID: <286134.c2056871692@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#issuecomment-2056871692
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it worth the trouble? I don't know. Maybe there's a fundamentally better way of doing all this that doesn't involve looking at what got downloaded during a restore.

I suggested this before, but I think we could use the NuGet packages to get information from the packages that are in the project and manage them in a smarter way.
However this *would* involve having to rewrite nuget-to-nix.
 
> Do we want all SDKs to support cross targeting to all RIDs like the binary ones do?

Yes, at least I develop windows tools in Linux and I believe other people would want to be able to develop for all RIDs.
If it's something we offer in the binary releases, we should have feature parity with it for the source build in my opinion.
