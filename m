From: "ml21" <ml21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: Set NuGet.config path explicitly
Date: Fri, 09 Feb 2024 21:02:58 +0000
Message-ID: <277713.c1936598508@nixpkgs.nixlore.dev>
In-Reply-To: <277713@nixpkgs.nixlore.dev>
References: <277713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277713#issuecomment-1936598508
X-GitHub-Login: ml21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please, merge this pr...
> > @Prunkles thank you, I really need this feature (I use own isoliated baget server)
> 
> @ml21 Didn't you confuse this PR with #277702? The baget issues are fixed by it, not by this PR

Probably I don’t (but I’m newbie in nix and can be wrong) - I have isolated baget server and nuget.config in dotnet project. And when I use buildDotnetModule, it tries to restore from nuget.org instead my baget.
