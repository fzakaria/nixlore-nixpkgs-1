From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Tue, 17 Dec 2024 18:44:30 +0000
Message-ID: <362278.c2549316842@nixpkgs.nixlore.dev>
In-Reply-To: <362278@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#issuecomment-2549316842
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The only blocker for this really is combine-deps.nix, if that's changed to support JSON instead of nix files, we could already put it into practice.
> 
> Yeah, I'll try to do that at least for the next SDK updates.

Thanks, sorry I didn't do it myself but I really don't feel confident to even attempt it. I feel like I'd just end up breaking everything instead 😅
