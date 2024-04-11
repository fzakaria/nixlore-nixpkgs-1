From: "aisamu" <aisamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack-tools: include darwin
Date: Thu, 11 Apr 2024 15:15:58 +0000
Message-ID: <303169.c2049936863@nixpkgs.nixlore.dev>
In-Reply-To: <303169@nixpkgs.nixlore.dev>
References: <303169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303169#issuecomment-2049936863
X-GitHub-Login: aisamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Would you like to also test x86_64-darwin?
> > 
> > 
> > I don't have one of those available to test right now, but will have one in 2 weeks!
> 
> I think you can run x86 programs on an arm mac with the rosetta thing?

You're absolutely correct. I intentionally don't have Rosetta in this machine to avoid sneaky, incorrectly-built programs to "just work" (but slowly and inefficiently).
Uninstalling it unfortunately doesn't seem straightforward.

I actually adopted this after learning I had been using x86 Emacs for almost a year, because `emacsWithPackages` hadn't been updated for multi-arch (regular `emacs` was working, so it took me a while to track it down)!
