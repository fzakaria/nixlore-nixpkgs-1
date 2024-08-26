From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: decomissionate urandom
Date: Mon, 26 Aug 2024 22:46:29 +0000
Message-ID: <337478.c2311238251@nixpkgs.nixlore.dev>
In-Reply-To: <337478@nixpkgs.nixlore.dev>
References: <337478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337478#issuecomment-2311238251
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is at least part of the message, though. 

The "kick as a putrid corpse" spin you are conveying here - it is not.

> Another one is, that being in maintainers-list.nix will be a point of pride for anybody who made it in there and make it much easier to activate them again in the future.

I ~~am~~ was not interested on deleting entries on maintainers-list.nix. 
As I said, the issue is around packages maintained in name only.

> I can empathize with getting frustrated over the RFC not moving forward

Since we are talking about barriers of communication here, I dare to disagree.

RFCs are reserved for structural changes - as explained in the README, section [When this process is followed](https://github.com/NixOS/rfcs?tab=readme-ov-file#when-this-process-is-followed).
Orphaning packages is arguably not a structural change in Nixpkgs.

On the other hand, not a long time ago, in a heated discussion I suggested that [adding meta.repository](https://github.com/NixOS/nixpkgs/issues/293838)  should be the subject of an RFC.
Among other arguments, it was dismissed because RFCs are slow and tiresome and _frustrating_.
(And I can't censor them - from what I found around, this is a general feeling that is brought about time after time.)

Well, the code adding meta.repo was merged. Maybe RFC process was unneeded after all...

Oh! A couple of weeks later it was reverted because it caused a bug that broke evaluation of some closed-source binary-only packages.
Who would have thought...

> Why not at (the very) least publish the method that you use for selecting the people that you want to take off the list?

I was initially polishing some ideas for a shell script, but it was basically filtering people with commits older than a threshold, like 12 or 18 months. This can be done in a local checkout of code.
After that, some filtering on GitHub API would be useful to clean up, but it would require extra code for dealing with anti-flood measures...

> Why not at least type out a standard text block, thanking people, telling them that they're welcome back any time

It would be a nice idea!

> Has this work been done as part of the PRs?

Some packages were adopted while I did some cleanups.
An issue about adopting critical packages was opened too: https://github.com/NixOS/nixpkgs/issues/327779

> 
> Have you written out this deliberation of yours somewhere? Because that's What I would have suggested.

Feel free to suggest it again: https://github.com/NixOS/nixpkgs/pull/310759
