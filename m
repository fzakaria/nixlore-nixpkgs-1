From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Tue, 22 Jul 2025 04:10:09 +0000
Message-ID: <406568.c3100815084@nixpkgs.nixlore.dev>
In-Reply-To: <406568@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#issuecomment-3100815084
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also a record concerning processes because I've been increasingly often late with reviews. So far we've seen arguments but no explicit rules about "how long one should wait for reviews prior to merging, what kind of changes are ok without reviews,,&c", and my personal opinions currently are that:

- having explicit rules would be net harmful,
- it's expected that people are sometimes unavailable,
- it's also expected, that other people may go ahead and change stuff even if some "vested parties" are unavailable; that's the risk that comes with "being unavailable"

In case of this PR specifically, the nixpkgs-side commx that happened was more or less the following:

- We'd talked through these changes with Connor during some video calls,
- The PR had received reviews by another maintainer, Dan.
- Connor still messaged me with another reminder, effectively ensuring "consent".

I think these interactions involved managing conflicts of interests (e.g. contributor v. employee), and managing perceived senses of "ownership" ([imo] nobody rightfully "owns" anything in Nixpkgs, but feelings get hurt). None of the interactions were as such obligatory, and time surely could have been saved. There's likely a bunch of PRs in the backlog for which it should've been saved. Time and, I imagine, frustration. There's got to be, somewhere, the balance where things do move forward, but no angry discourse "willy-nilly merge" threads are opened. I'm hoping we're not too far from the balance
