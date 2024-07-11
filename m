From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Thu, 11 Jul 2024 17:30:14 +0000
Message-ID: <294504.c2223502122@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2223502122
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh sorry, I'm not sure if I read about this PR being unblocked and forgot or if I just missed it. Anyways, apologies! But hey, this has been a pleasant surprise at least ;-)

> I left this change as a fixup commit in 02e2ecd for you to have a look at. @Ma27 @tie WDYT about this approach?

I'm a little torn on this. On one hand I like it (and it solves the output issue!), OTOH this seems a little... unexpected?
But given that I'm not aware of any actual use for this, I'm willing to accept that change as long as it's well-documented in both the manual and the release-notes.

> IIRC, @Ma27 you added the JIT-stuff and removed the dependency on clang-wrapper from those files explicitly

I can try it out. I mean, the jit test should explode already if that's the case (but to be sure, I can probably dogfood the change on one of my private systems as soon as I've reviewed it).
