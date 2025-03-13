From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openra depends on insecure dotnet-runtime-wrapped-6.0.36
Date: Thu, 13 Mar 2025 23:02:06 +0000
Message-ID: <360335.c2722873998@nixpkgs.nixlore.dev>
In-Reply-To: <360335@nixpkgs.nixlore.dev>
References: <360335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360335#issuecomment-2722873998
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Dependencies have now been updated in upstream!
> 
> And it has been released https://github.com/OpenRA/OpenRA/releases/tag/release-20250303

It seems like that release didn't include the upgrades to .NET 8.

I'll still take a look at updating, and maybe add a version from the `bleed` branch, which is the only one that is upgraded to .NET 8
