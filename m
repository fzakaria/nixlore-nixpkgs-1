From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: decomissionate urandom
Date: Mon, 26 Aug 2024 18:09:19 +0000
Message-ID: <337478.c2310779183@nixpkgs.nixlore.dev>
In-Reply-To: <337478@nixpkgs.nixlore.dev>
References: <337478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337478#issuecomment-2310779183
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres this level of carelessness is not what I'm expecting to see, when approaching an issue where we as a community essentially say to a person: "We don't need you any more, you can go"

- You created an issue without linking to any related conversations, and when this [is pointed out to you along with a suggestion for a connecting RFC](https://github.com/NixOS/nixpkgs/issues/290642#issuecomment-1959761403), your response is essentially "eh, different thing" without clarifying any connex or difference and how such difference would affect your judgement (and AFAICT, all of this so far is based on **your** judgement alone)
- When your (duplicate?) issue failed to attract much engagement, you just went ahead and created [a bunch of PRs for kicking people out](https://github.com/NixOS/nixpkgs/pulls?q=author%3AAndersonTorres+treewide%3A), **in which you don't even link back to your new issue** (from the perspective of a maintainer targeted such, that must feel very discouraging and willful)
- Where the discussions around RFC55 seem to be very mindful around the human side of such a push, worry about how to make it clear to people that they'd be welcome back in the future, even going so far as to create a "retired" team. You seem mostly oblivious even putting a "thank you for your service" just as an oh-btw - afterthought.
- Why are we even focussing on kicking out maintainers? I can get committers, since those are security-relevant. But the only downside of an inactive maintainer, is that they might not respond to pings at a given time of the year. I would argue that your effort to "clean up" here is actively harming the community, because even an inactive maintainer may contribute their knowledge at times, or somebody may have luck contacting them when dealing with an especially tricky situation.

I have been less active in nixpkgs at times and I can tell you for sure that I'd have been greatly offended if I woke up to some rando removing me from my packages and the organization, without even proper community backing.

I understand if there is a language barrier when trying to communicate effectively, but this is not a simple technical issue, where we can easily fix stuff afterwards, or play around with changes.

Therefore, in an abundance of caution, I'll close down your other related PRs for the time being and I'll ask you to work in a more consensus - oriented fashion, if you feel you have to question people's roles with the project in the future.
