From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for the committer delegation team
Date: Tue, 06 May 2025 14:17:06 +0000
Message-ID: <392548.c2854749468@nixpkgs.nixlore.dev>
In-Reply-To: <392548@nixpkgs.nixlore.dev>
References: <392548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392548#issuecomment-2854749468
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I also had to report [a similar issue] in early March, reaching out to the moderation team for help mediating the situation; ~~the Nix Foundation~~ @zimbatm announced [the mediation service] shortly afterwards, and I do not know whether there's a causal relationship there.

Unfortunately, the whole ordeal left me too drained to get the mediation process started and revisit the entire thing again... or contribute to nixpkgs much (if at all) in the last 2 months.  😓 

The behaviour you describe, lines up very well with my own lived experiences, especially:
1. He seldom admit faults, or acknowledges at all being corrected on factual points ;
   this has been particularly difficult for me, as he repeatedly brought up the same factually-incorrect points in that PR, to the extent it felt like being gaslit about my own motivations for the change.
2. A lot of the feedback seems arbitrary, or even outright contrafactual at times, and every time it gets harder to assume he didn't first decide to reject merge, then searched for reasons to support that.
3. Every single interaction has been exhausting, both from the never-ending rounds of “feedback,” and after a while simply because seeing him show up at all, was a source of anxiety.[^trauma]

To be clear, (1) and (2) do not imply malicious intent and can be entirely explained by [belief perseverance]: humans tend to disregard new information when it conflicts with their pre-existing opinions or beliefs, rather than update them to take new facts into account.  The ability to critically examine and reconsider one's position, is both a learnt skill, and absolutely necessary for collaboration.

I agree with you there's been a regression since the time he was granted commit privileges again, and as things stand, I believe it is an active obstactle to contributing to nixpkgs, not (just) for myself or you, but moreso for a wider array of contributors.[^src]
While Sandro *could* presumably improve, and somewhat did during the period when he did not have commit privileges, I believe there are multiple things to consider:
- as you said, chances must be predicated on change, which was clearly stated when Sandro was reinstated, but no obvious, *lasting* improvements occured ;
- while some amount of interpersonal friction is nigh-inevitable, and we need to be able to resolve those, here interactions with a single actor have been recurring issues for a wide number of contributors, and said actor does not appear to adjust their behaviour to cause less friction with others ;
- *corrective* actions do not need to be *punitive*: a potential removal of commit privileges would ideally enable Sandro to grow *and demonstrate* the skills needed in a collaborative environment, at which point he could re-apply for commit privileges ;
- more generally, the behaviours we enable within nixpkgs, are behaviours which become normalized in the project itself (as newcomers learn a community's social norms by example, and existing contributers may leave) and the Nix community at large: as such, patterns of problematic behaviour have a disproportionate effect on what the community will be in the future.

> Communication is hard and any FOSS project has its conflicts. [...] But ultimately, I do think that he is not sufficiently attentive to his ability to cause harm to Nixpkgs, and being able to understand the difficulty of participating in a collaborative project doesn’t mean that we can just accept it when problems like these persist.

Absolutely, and doubly so because conflict *resolution* involves being able to discuss the presence of conflict.  Absence of discussion about an ongoing conflict, is the very opposite of an absence of conflict.

> I didn’t want to write this, I didn’t enjoy doing so, and although I realize and regret that posting this will surely hurt Sandro (it would hurt me, too), I don’t want to make it personal.

Thank you so much, @emilazy, for lending your voice to those issues.  I appreciate this cannot have been easy to write, and I assume it was harder than my reply (which left me shaking as I write those closing words)

I do not believe this should be personal either.  This isn't a question about Sandro or us.  This is a matter of which social norms we want for the Nix community, and whether we build it into a *safe,* inclusive environment, or merely pay lip service to those ideas.

[a similar issue]: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2692288991
[the mediation service]: https://nixos-mediation.org/
[belief perseverance]: https://en.wikipedia.org/wiki/Belief_perseverance

[^src]: This opinion is grounded both on what other contributors have told me in private, as well as my own experience with community organization and maintaining safe, welcoming spaces, more than my history of interactions with Sandro.
[^trauma]: I should ask my therapist, but now that I wrote it this way, it seems obvious this is psychological trauma.  Obviously, a collaborative environment where some contributors “causually” traumatize others, is neither a safe environment, welcoming to new contributors, nor in fact conductive to the quality and quantity of work needed to realise the nixpkgs/NixOS project's ambitions.
