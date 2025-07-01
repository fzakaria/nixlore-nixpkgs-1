From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add knownVulnerabilities to old libxml2
Date: Tue, 01 Jul 2025 19:07:53 +0000
Message-ID: <421204.c3025209804@nixpkgs.nixlore.dev>
In-Reply-To: <421204@nixpkgs.nixlore.dev>
References: <421204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421204#issuecomment-3025209804
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I gave 👎 because it feels unfair to brush my comment off as bikeshedding.

Ah, that's my fault then.  I think your comment was completely reasonable, I just don't think this should need to be blocked on it.  I don't think it was bikeshedding to suggest unifying them, but I expected that any attempt to unify them would invite bikeshedding, because there were multiple ways for that to be done, and I don't think security markings should be help up for refactors.

> Note, that I did **not** "request changes", so I am not blocking anything. I'd be perfectly happy with a comment along the lines of "yeah, you're right, but I'm not up for it, so I'll proceed as-is". It's just the reasoning and the way your comment came across that I am unhappy with.

None of this was clear, because all the only communication I had to work with was "👎".  In the absence of more information, all I can get from that is that there's some sort of problem with the PR, and I don't understand what it is, which makes me nervous about merging.  I'd urge strong caution about using the 👎 reaction for that reason — since it communicates so little except for a negative attitude, it's a recipe for conflict and misunderstanding.  (IMO it was a mistake for GitHub to ever add it. It's a rare exception where 👎 can have a positive impact on a conversation.)

> I'd like to strongly oppose this. _At no time_, I asked for neither additional work, nor package cleanup. I _only_ talked about _the change you made_. You repeated the same `knownVulnerabilities` in multiple places, where I said: This can be done better. Better as in "more maintainable". Which _is_ key here, because that's how we got here.

To me it wasn't about the change I made — two mistakes had been made here: one was adding the same package override three times, and the other was not listing the vulnerabilities, and I was fixing one of them.  We had three instances of the same package before, and three after.  Nothing about listing the vulnerabilities makes any future change any harder. But I would very much like to solve this problem, I'd just like to use my energy on a more systemic fix. That's what I'm trying to do in #421201.
