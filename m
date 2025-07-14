From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 14 Jul 2025 19:49:56 +0000
Message-ID: <425040.c3070766707@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3070766707
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see repeated comments re quality of packaging and the potential for unmaintained packages.
> 
> Given the exodus of prior maintainers, I would have thought encouragement and engagement with _potential_ new maintainers would be a priority for nixpkgs?

Yes, absolutely! That’s part of why I would encourage people who want a certain piece of software to try packaging it – many contributors are willing to put in a lot of time and energy to help with that, and it’s a much better guarantee that the package will be added and maintained than throwing a request out into the void.

> If poor quality PRs being merged is a significant problem - should the lense not be on those reviewing/approving them rather than authors?

I agree that we should have more scrutiny of bad reviews/merges! But I don’t see “bad PRs get merged” as the central problem – if someone goes through the list of package request issues, packages it, and then it’s rejected, that’s demoralizing whether it’s for reasons related to the quality of the PR or because the software itself seems like a bad idea to package. I think that is discouraging 

And even a good‐quality PR adding a new package doesn’t predict whether or not the maintainer will be interested enough in the package to maintain it over the long term. We don’t have great monitoring of whether a package is continuing to be maintained or even works, so these problems often only show up much further down the line. I don’t think we should heavily scrutinize these things or try to guess where contributors are at; I just think we should align the incentives to not give off the impression that we encourage packaging things that you have no personal interest in, in the first place.

> I've personally at times found something draft/unmerged, which has ended up being useful. Whether as a point of comparison vs something merged, or as a starting point, or even a reviewer's comments on something that doesn't get merged.

Yep. I have no problem with draft or closed PRs; I think that’s great.

> I appreciate the time that maintainers devote and the need to prioritize resources. However this change in policy doesn't seem (from a non-maintainer side) well thought out. eg. I've seen no replacement forum/thread on Discourse, I've not even seen a discussion or notification re the change in policy. If it is there, then discoverability seems.. Problematic.

I’m not sure a 1:1 replacement makes sense, honestly. Would it make sense to point to a Discourse thread with an identical template? It would result in less GitHub issue clutter, but it seems like the same problems would prevail where requests usually either go into the void or lead to outcomes we’d rather not encourage.

> Also reading some parts of this thread and the previous one (for example), it's hard to not feel that some of the language towards newer people (who may fall short on "quality") comes across as somewhat derogatory.
> 
> Given the high barrier to entry Nix has, these same people are likely to be your best potential source of new maintainers/contributors?

To be clear, I don’t wish to come off that way, which is part of why I’m not bringing up any specific examples myself. I don’t think the issue is “new contributors write bad packages”, or anything like that; it’s “when we encourage people to be motivated by checklists rather than genuine interest in what they maintain, it’s natural that interest in long‐term maintenance will suffer as a result”. We put a lot of resources into review and educating new contributors; if that gets applied towards a package the contributor is interested in maintaining for the long‐run, then the result is a good package and a skilled contributor.

I do think we need to be able to speak frankly about these dynamics and about the disconnect between limited volunteer maintenance resources and user expectations around package requests. The project is ultimately run by and for its contributors, as codified in our [values](https://nixos.org/values/) and governance structure. I don’t mean to come off as elitist – dividing users and committers and new contributors – when I say that our GitHub infrastructure is there for serve contributors; I just mean to clarify the context in which a Nixpkgs GitHub issue is operating and why issues like package requests tend to languish or result in unfortunate dynamics. I think we should do more to encourage users to become contributors.

> When it comes to unpackaged software, those new to the project, who also _might_ dip their toes in... Perhaps primarily to scratch an itch of their own, and/or to try their hand at contributing back to the community - by learning and producing something that's "popular but unpackaged"... To me, issues seem a natural place to look and where such a person may end up?
> 
> Perhaps there should be a separate repo for packaging new software - that can manage just new PRs and/or track unfilled requests? It just doesn't feel like this new status quo "improves" anything..
> 
> Ultimately just my thoughts, but i just wanted to share - as it feels like the kind of thing that could result in less contributors, rather than more.
> 
> I'm not here to debate any of this, I'm just sharing an "outsiders" opinion.

FWIW, even if we stopped accepting new packaging requests (and even then only kind of – the template is gone but people still regularly open them), there’s still over 2,000 open issues with the label. So I don’t think we are in danger of running out of requests any time soon. Admittedly, I think it would probably be best to see about closing many of those in the future.

I don’t have any problem with people finding software they’re interested in maintaining from the issues. But I do think that getting a durable interest in a new package like this is not a super common experience for new contributors. I would be interested to hear from contributors who first heard about software from package requests that they now actively maintain and use months/years down the line. I know it happens sometimes, but my impression is that the proportion of drive‐by package additions or languishing requests is much higher. I do think that the Discourse and Matrix are probably more conducive to this kind of thing going well – not having a single funnel with a cookie‐cutter template means that things that get raised there are more likely to be something that the requester is strongly interested in and that a contributor may find compelling.

Hopefully this doesn’t seem too much like debate, I am just sharing where we are coming from on this 😅 The reality is that we have insufficient maintainers for the set of packages we already have… maintainers aren’t fungible, so the answer to that isn’t to just shut off all new package requests. But a little friction isn’t inherently a bad thing – it helps us signal where we think energy is most usefully directed. We could probably have a bot that pipes `nix-init` results into a PR, but I don’t know if the long‐term results would be desirable.
