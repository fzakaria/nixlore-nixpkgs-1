From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Tue, 05 Mar 2024 12:47:32 +0000
Message-ID: <293312.c1978704539@nixpkgs.nixlore.dev>
In-Reply-To: <293312@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#issuecomment-1978704539
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the company developing Yuzu took money for early access releases that specifically supported a yet unreleased game

[This is false](https://www.reddit.com/r/yuzu/comments/1b51wuf/yuzu_did_not_play_totk_before_the_release_date/), PRs and support for unreleased games were denied.

> did not forbid discussion of piracy on their private Discord

False, they even had a bot for that.
![image](https://github.com/NixOS/nixpkgs/assets/40663462/3e604048-7a8a-4dac-9dda-4c10dbb842f8)

At least, publicly. On the other hand, I've read that [privately](https://imgur.com/ZWoSZSt)...

> Hydra caches forever

[Not necessarily](https://discourse.nixos.org/t/upcoming-garbage-collection-for-cache-nixos-org/39078).

> this will work essentially forever

Nixpkgs in theory should be able to build everything even without Hydra.
Now, it is true that (as the link above says) Hydra will not delete source codes due to the fact that old project sometimes disappear, but I think it is meant in the case someone checks out an old version of nixpkgs, not for making it possible to leave a dead package in nixpkgs' HEAD.
This is me speculating, though, so I'll make no further comments.

> There was no ruling that Yuzu is illegal

It is true that [Exhibit A](https://storage.courtlistener.com/recap/gov.uscourts.rid.56980/gov.uscourts.rid.56980.10.1.pdf) specifically mentions "[the] Defendant enjoining it and its members" and "third parties acting in active concert and participation with Defendant", and... I admit I'm not qualified for further comments.

And Citra was caught in the crossfire simply because they shared developers, Nintendo didn't say anything about it specifically.
