From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Tue, 17 Dec 2024 18:38:11 +0000
Message-ID: <362278.c2549300327@nixpkgs.nixlore.dev>
In-Reply-To: <362278@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#issuecomment-2549300327
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Documentation could be backported, but the deprecation notice staying in the 25.0s release notes seems reasonable to me.
> 
> If the documentation is backported, I'd say we should move the release notes back as well, as they mention the support for JSON files.

I disagree, because the change happened _after_ 24.11 was released, so it doesn't make sense to me to be in its release notes.

However if you did go down that route, you'd end up with two lots of release notes:
1. 24.11: added support for JSON lockfiles
2. 25.05: deprecated support for nix lockfiles; this will be removed in...
