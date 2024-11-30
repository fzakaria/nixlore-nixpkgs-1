From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] gerrit: 3.10.2 -> 3.10.3
Date: Sat, 30 Nov 2024 22:26:42 +0000
Message-ID: <360562.c2509403902@nixpkgs.nixlore.dev>
In-Reply-To: <360562@nixpkgs.nixlore.dev>
References: <360562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360562#issuecomment-2509403902
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At a glance, I see quite a few things in the patch notes that have potential for breakage. This reads more like a minor release than a patch release with changed behaviour, major refactors and new features.
> 
> Stable should generally only receive changes that either must happen regardless (i.e. security) or have little potential for breakage any by breakage I mean any kind of breakage, including spacebar heaters.
> 
> Unless there is very good reason to, we should not change stable.

Then please point out what you are referring to. Gerrit developers maintain the last three minor releases (currently 3.10, 3.9 and 3.8) and keep them updated with bug fixes. There will surely be another point release with security fixes in the future, since many times they include some. Point releases are done every 6-12 weeks. Do you want to block every future point release because 3.10.3 looks too much for stable for you? Or should we compile Gerrit from source and cherry-pick only the security fixes and maintain our own Gerrit version? That really doesn't sound reasonable to me.

I'm using 3.10.3 in production since the day of the release and I confirm no breakage.

It's already hard to get trivial things into nixpkgs. Please don't add more effort than needed to contributors. If you are not comfortable with merging this one, then that's fine, but please don't block it (not sure if "changes requested" does that). Leave the decision to the maintainers then.
