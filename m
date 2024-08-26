From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: decomissionate urandom
Date: Mon, 26 Aug 2024 21:34:34 +0000
Message-ID: <337478.c2311140425@nixpkgs.nixlore.dev>
In-Reply-To: <337478@nixpkgs.nixlore.dev>
References: <337478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337478#issuecomment-2311140425
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*REMARK* I mixed quotes from different people in this reply, please don't nail me to it. I tried to keep each answer self-contained.

> Can I ask honest ask the reason why we are focusing in keeping inactive maintainers?

I already gave one reason: `even an inactive maintainer may contribute their knowledge at times, or somebody may have luck contacting them when dealing with an especially tricky situation`.

Another one is, that being in `maintainers-list.nix` will be a point of pride for anybody who made it in there and make it much easier to activate them again in the future.

> Maintainers are also security-relevant.

A fair enough point. Also a few other good points, all around. And yet, a PR for removing somebody is still not the place for making them.

> > where we as a community essentially say to a person: "We don't need you any more, you can go"
>
> This is neither the intention nor the message those pull requests are passing.

It is at least part of the message, though. No matter how much legitimacy the process has (which in this case it didn't), that message will always be part of the mix. Which is why I want us as a community to deal with this with matters like this in the most mindful and empathetic way possible.

> I did not feel the necessity of over-explaining this orthogonality.

Even when looking at everything I could find (let alone just looking at this PR) I didn't feel at risk of being over-explained to. In fact, I would have wished for some reasoning (e.g. many of the arguments now made in these comments). Was there a link to an RFC that I might have missed?

> > * When your (duplicate?)
> 
> As I said above, not duplicate but orthogonal

Not fully orthogonal either: There may be many differences between contributors and maintainers, but a few similarities remain:
- there are people that these roles refer to
- who we ask to provide resources to the community as part of fulfilling their roles
- who take pride in having fulfilled their roles and will take pride if fulfilling their roles in the future

We need to be aware of this dimension when asking people to step out!

> > (and AFAICT, all of this so far is based on **your** judgement alone)
> 
> As I said above, it is a practical issue: maintainers not interacting with the codebase in a long span of time.

I can empathize with getting frustrated over the RFC not moving forward and wanting to take matters into your own hand. However, there is a reason that people felt the need to do an RFC around an issue very similar to this: This is not about just another list in source code: This is about just another list in source code **with human names on it**.

Why not at (the very) least publish the method  that you use for selecting the people that you want to take off the list?

> > this level of carelessness is not what I'm expecting to see
> 
> Here is one example that the even the maintainer concur that they're inactive: [#330232 (review)](https://github.com/NixOS/nixpkgs/pull/330232#pullrequestreview-2202454694) (not sure @bendlas you decided to [ping the maintainer again](https://github.com/NixOS/nixpkgs/pull/330232#issuecomment-2310800991) in this instance).

I appreciate your use of irony. I'll repeat my explaination from one of the closed PRs here: `Any reasonably polite person would say "sure, count me out". The fact that this was never properly discussed or decided, invalidates the whole process.`

In essence, I was trying to make a point of inviting people back in, when they might have felt pressured to agree without due process.

> putting pressure on they without further discussion (and closing their PRs preemptively, again, without at least some discussion) is not the kind of reply I expected from someone that is against the idea.

Again, appreciate the irony. And again I did what I did in attempt to undo some of the damage I saw in front of me and to take the opportunity to make it into an invitation to contribute again.

> As I said before, despite recent events, Nixpkgs is very welcoming.

I'd argue that asking people to leave in such a careless way, is making it less so.

> Therefore, the cleanup is still useful.

See, here is something I'm honestly not getting: If we deem it necessary to tidy up. Why not go the extra mile to make sure that people know what is what, when they are removed from a list? Why go with bland statements like `Since xxxx is inactive.` (or not even that), while leaving a default PR template in? Why not at least type out a standard text block, thanking people, telling them that they're welcome back any time, referring to a well-reasoned issue (which https://github.com/NixOS/nixpkgs/issues/290642 is **not**, even if you do "not feel the necessity of over-explaining"), maybe even taking the time to list their contributions?

Also about the usefulness of this cleanup: In https://github.com/NixOS/nixpkgs/issues/290642#issue-2149275657, you state `They should be listed, formally retired and their packages put to adoption.`. OK. Has this work been done as part of the PRs?

Here https://github.com/NixOS/nixpkgs/issues/290642#issuecomment-2105397276 you state

> ~I am cogitating another idea: mark them as inactive at maintainer-list.~ Abandoned idea.

Have you written out this deliberation of yours somewhere? Because that's What I would have suggested.

I imagine an `active` flag on a maintainer would actually be very useful:
- it would encourage them to start contributing again, to get that `active` back, instead of alienating them by erasing their contribution mark
- it would allow a bot to post something like `It seems you pinged XXXX, who has unfortunately been inactive lately, please consider finding more eyes to look at this. This issue/PR has also been automatically escalated to the nixpkgs adoption agency. Thank you for your patience`
- we could still take away their moderation powers, while they're not active, while keeping the recognition for as long as we keep the package

---

There would be more to respond to, but I'll stop now. I hope that my stance is clear: I'm not against cleaning up our maintainers list, per se. But I would like us to at least leave an appropriate paper trail, when having to do the open-source equivalent of HR, and better yet, actually take the human element into consideration -- which we can do precisely because we're not about money.
