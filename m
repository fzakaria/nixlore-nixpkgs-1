From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: update dotnet 6/7/8 with april 2024 updates
Date: Tue, 16 Apr 2024 12:49:33 +0000
Message-ID: <304385.c2059015270@nixpkgs.nixlore.dev>
In-Reply-To: <304385@nixpkgs.nixlore.dev>
References: <304385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304385#issuecomment-2059015270
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GGG-KILLER sorry if I'm duplicating your work, but I just added a commit that switches `garnet` to a 6/7/8 composite sdk.

Oh nice! You didn't, the method I was going for was just doing `-p:TargetFramework=net8.0` since it'll run with the .NET 8 runtime there's no need to build the other TFMs.

I was having issues with running `fetch-deps` as it causes a native exception and the restore just dies without doing anything.
