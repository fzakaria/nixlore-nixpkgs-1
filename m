From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Thu, 27 Mar 2025 00:04:54 +0000
Message-ID: <387072.c2756032776@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2756032776
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to share a case that I think demonstrates a much healthier workflow. This is a [PR that I made](https://github.com/NixOS/nixpkgs/pull/365976), adding a ZSH plugin to nixpkgs. This was one of my favorite nixpkgs interactions as a contributor, and I want to go through some of the things that made it feel so rewarding to me.

- As discussed above, all the review comments came in one batch. But, going above this, the reviewer didn't just give suggestions, but actually provided direct code changes. This takes the load off the contributor to figure out exactly what the request meant, since they have a direct example of the change. This is obviously more involved as a reviewer, but if we had examples in the docs that could be quickly linked to, it would make the contributor's job easier. 
- Language like "could make use of" help to make it clear that something is more of a stylistic request. Often, I see review comments like "Don't use `rec`" or "This is an anti-pattern". And, sure, I may agree with those on a technical level, but as a contributor, it feels like you're suddenly in trouble for not knowing about an underdocumented paradigm. In my eyes, a contributor has already done the most important thing - they made the PR in the first place. They shouldn't feel micromanaged during the review process, especially if the PR is important to them.
- This is harder to gauge, but the conversation felt human. Reviewers will often review a *lot* of PRs in one sitting, and I think at some point you forget that you're talking to humans on the other side. I'll be an example of this - when I was starting out with NixOS, I had a lot more empathy for other beginners. But, now, a lot of things feel "easy" to me - of course flakes don't track git files unless they're added, of course you should be tracking `nixos-24.11` instead of `release-24.11`, of course that error indicates you forgot a semicolon even though the error is several lines down from the actual problem line. But, these facts *aren't* obvious - I'm just used to them. Taking a moment to remember how I felt in the beginning helps me as a reviewer, and I know it's how I'd want to be treated as a contributor.
- The entire review process happened quickly, rather than within a few days or weeks. Of course, this isn't always possible - people have other responsibilities. But when your PR is sitting in limbo with no response after a few days, it's hard to know exactly what to do. The only real solution to this is more reviewers, but I think docs can help here when it comes to discovering platforms like the "Ready for Review" thread on Discourse. (This *is* actually somewhere in the docs, I believe, but CONTRIBUTING.md is a bit hard to parse. Ideally, it would be restructured into the `nix.dev` style, as I've said above. This is a large undertaking, though.)

I think we should cultivate a culture where people can talk about these things. If I was being a bit harsh in review comments, I'd like someone to let me know about it! In the same vein, I think we should do the opposite. @ambroisie made me feel really valued as a contributor, and I want them to know it meant something. Normalizing these kinds of conversations makes the ecosystem better for everyone - contributors and reviewers alike.
