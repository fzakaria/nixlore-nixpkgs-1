From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dogecoin: restore
Date: Mon, 16 Sep 2024 12:32:12 +0000
Message-ID: <341302.c2352788976@nixpkgs.nixlore.dev>
In-Reply-To: <341302@nixpkgs.nixlore.dev>
References: <341302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341302#issuecomment-2352788976
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the point here is to have common good sense and where we set the minimum threshold to merge a PR.
> 
> I tend to make sure that every least single thing that can be improved needs to be done before merging, while you're advocating for doing it "later"(tm).

Like many of us, I too am a perfectionist. I also like to see this sort of thing happen but we need to recognise our perfectionism and take care to not impose it on others too much when we don't know whether they share it. As I mentioned, I think it's fine to *suggest* such improvements but I draw the line at *forcing* them onto others.

That's especially true if it's clear that the change isn't intended to be of an improving nature in any way. I wouldn't even think to suggest refactors in a simple version bump for instance and I don't think you would either. A revert is about as much of a code improvement as renaming a file. Expecting refactors is inappropriate in either case.

> it should be up-to-date and correct in every aspect from the start.

While I too love each and every thing in Nixpkgs to be perfect, this is too much to impose onto those who don't care as much.

Also consider that this is code that was already in Nixpkgs. It's not ideal but more than acceptable and only things that are truly unacceptable should be blocked.

> I simply disagree with your assessment and the way my points were dismissed just because you don't agree.

I don't do this because I disagree with your desire for improvement, I do this because speaking up against aggressive nitpicking the right thing to do.

We should all know by now that it's not exactly welcoming to have such changes imposed onto you. We've had numerous discussions on this. There's even a [documented policy against nitpicking PRs to death](https://github.com/NixOS/nixpkgs/pull/264651) now.

> That said, our differing views won’t stop me from grabbing a drink with you if the opportunity ever arises.

Sure, I'll likely be at NixCon if you're going.

> I don’t see myself as a gatekeeper; my goal is to help contributors improve, which is, in my view, a key role of maintainers.

The problem is that you are. I don't even want to know the amount of PRs that I have requested nitpicks on that then went silent and I forgot about them. That's how PRs die and you lose contributors.

Please answer honestly: Would this PR have been merged as-is if your nitpicks weren't resolved by the end of the week?

If the answer to that is "no" then you are indeed a gatekeeper.

As you mentioned, gatekeeping isn't strictly a bad thing: Truly unacceptable things should be kept away by someone assuming a gatekeeper role.  
That should be reserved for things that actually hurt us though. A `rec` rather than `finalAttrs` or `sha256` rather than `hash` do not hurt us in any significant way and there isn't even consensus on the former; that one is a matter of taste in many respects.

> That was my last comment in here, I think I made my point and I don't want to spend more time on this, it's too much already. Feel free to catch me on Matrix if you want to discuss this further.

I read this when I had the rest of my reply written out...
