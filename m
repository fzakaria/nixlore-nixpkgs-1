From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ISSUE_TEMPLATES: remove the package request template
Date: Wed, 16 Apr 2025 21:43:29 +0000
Message-ID: <391926.c2810882376@nixpkgs.nixlore.dev>
In-Reply-To: <391926@nixpkgs.nixlore.dev>
References: <391926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391926#issuecomment-2810882376
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@polygon I can't give you a direct link to the message, since i don't know how to get it :<

But here is a transcript of the conversation that originated the issue:
```
Sandro:
I don't feel good about adding a more or less not that great maintained in the last 10 years load balancer written in C to the repo.
Do we accept that?
https://github.com/NixOS/nixpkgs/pull/383640

Are we doing checkbox driven development again

Sandro:
I don't get what you want to say
We remove software for that exact reason when it isn't building 🤷

K900:
I'm saying that we should not be adding software just because someone asked

Sandro:
broken + unmaintained -> 🚮

Sandro: [^2]
So you would 2nd to decline the software and close the PR and issue?

K900:
Yes

emily:
I am not sure having package request issues is such a great thing in general. having new packages added by people who don't know how the software is meant to work is a recipe for broken packages and later maintainer neglect (because nobody qualified to maintain the package cares about it)

mjm:
i was honestly considering suggesting the same thing. would be in favor of getting rid of that particular issue template

emily:
I think it's okay to say you'd like to see some software packaged, but something like a Discourse post is a better venue because it makes it less like "a problem with Nixpkgs that someone ought to come fix" and more just "someone asking for something"

it's also pretty open-ended. there's software that would be a bad idea to package but achieving consensus to close a package request on those grounds is pretty hard, so in practice we are just going to have more and more of them forever

mjm:
yeah i don't like the incentives created by having all these packaging request issues sitting around, prompting people to package them just to close the issue and not because it's something they actually want to maintain

```
(some time later)
```

Sandro:
Yep. I would really love to move them into an extra repo.

Ainz Ooal Gown:
weird thing is that I am using a ssh key not a PAT

Emily: [^2]
I think if someone PRs removing the template we can just do that 

no need to do anything about the existing ones immediately

Sandro: [^1]
Would you open that? I really don't have the time right now to participate in such a discussion 

Emily:
I think everyone is waiting for someone else to do it :P

but it looks like we had 4–5 committers in favour and no objections here at least

Sandro:
I am at a mini conf the next 2 days :P

Austin Horstman: [^2] 
*spiderman pointing at each other meme*

SigmaSquadron:
by the nonexistent power invested in me as the issue templates maintainer, i hereby smite the package request template from existence: https://github.com/NixOS/nixpkgs/pull/391926
```
