From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: decomissionate urandom
Date: Mon, 26 Aug 2024 19:23:41 +0000
Message-ID: <337478.c2310912629@nixpkgs.nixlore.dev>
In-Reply-To: <337478@nixpkgs.nixlore.dev>
References: <337478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337478#issuecomment-2310912629
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AndersonTorres this level of carelessness is not what I'm expecting to see, when approaching an issue where we as a community essentially say to a person: "We don't need you any more, you can go"

This is neither the intention nor the message those pull requests are passing.

This is a practical issue: there are maintainers not interacting with Nixpkgs in a long span of time.
The most immediate effect is that it brings a misleading impression that some packages are being maintained and cared by someone when they are not.

> 
> * You created an issue without linking to any related conversations, and when this [is pointed out to you along with a suggestion for a connecting RFC](https://github.com/NixOS/nixpkgs/issues/290642#issuecomment-1959761403), your response is essentially "eh, different thing" without clarifying any connex or difference and how such difference would affect your judgement 

The issue pointed by emilylange deals mostly with commit status. 
Albeit being related with the issue I opened, they deal with different scopes (even because commit privileges floating around bring some security challenges), and they can run mostly in parallel.

I gave a terse and direct answer to emilylange, not because I dismissed his information as not important, but because it was orthogonal.
I did not feel the necessity of over-explaining this orthogonality.

> (and AFAICT, all of this so far is based on **your** judgement alone)

As I said above, it is a practical issue: maintainers not interacting with the codebase in a long span of time.

> 
> * When your (duplicate?)

As I said above, not duplicate but orthogonal.

> issue failed to attract much engagement,

I disagree on both accounts:
1. the issue attracted a non-negligible amount of engagement
2. an issue does not necessarily need to attract a critical-mass amount of engagement in order to be worked out

However, I will not elaborate here - since I will close the main issue.

> you just went ahead and created [a bunch of PRs for kicking people out](https://github.com/NixOS/nixpkgs/pulls?q=author%3AAndersonTorres+treewide%3A),

My intention is not a violent kick as your wording is suggesting here. 
Again, it is working about the practical issue of packages being maintained in name only.

> **in which you don't even link back to your new issue** (from the perspective of a maintainer targeted such, that must feel very discouraging and willful)

This was a failure from my part. 
In order to not generate a flood of pings, I did not past the link in the commit message.
Usually I put them in a reply, via web interface.

However I was careless in recent PRs by not doing this upfront. 
Apologies for this.

>  * Where the discussions around RFC55 seem to be very mindful around the human side of such a push, worry about how to make it clear to people that they'd be welcome back in the future, even going so far as to create a "retired" team. 

To be honest, I never thought this is necessary. To me, in Nixpkgs anyone is welcome by default.
Nixpkgs is a very rare case of a warm, welcoming community, with a low barrier of participation - I dare to say, a very open doors policy.
People do not need to do more than sending a PR in order to contribute - and we even provide a mail thread when people can contribute with patches.

> You seem mostly oblivious even putting a "thank you for your service" just as an oh-btw - afterthought.

I did this in some cases when the person answered the PR, not as an afterthought but as a sincere acknowledgement.
Apologies for my terseness.

> 
> But the only downside of an inactive maintainer, is that they might not respond to pings at a given time of the year. I would argue that your effort to "clean up" here is actively harming the community, because even an inactive maintainer may contribute their knowledge at times, or somebody may have luck contacting them when dealing with an especially tricky situation.

As I said before, despite recent events, Nixpkgs is very welcoming.
Any of these retired maintainers are fully free to contribute, and they do not even need an entry in `maintainers-list.nix` to contribute.
Therefore, the cleanup is still useful.

Since I will not disagree with your final paragraphs, I will not pursue this further.
