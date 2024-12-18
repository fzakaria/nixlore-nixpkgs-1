From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-24.11] dotnet: migrate nuget lockfiles to JSON
Date: Wed, 18 Dec 2024 20:06:24 +0000
Message-ID: <366269.c2552172743@nixpkgs.nixlore.dev>
In-Reply-To: <366269@nixpkgs.nixlore.dev>
References: <366269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366269#issuecomment-2552172743
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would it be reasonable to re-generate json lockfiles for those packages too, and amend the treewide commit?
> 
> I sort of don't think it's worth the effort, because it's mostly due to packages that have already made changes that weren't backported.

That's fair.

> If someone wants to do it though, I have no problem with that.

If so, probably best to use @GGG-KILLER's script: [`migrate-nuget.sh`](https://gist.github.com/GGG-KILLER/3a52e6244bbd14dd38e27f115e0ad2d6)
