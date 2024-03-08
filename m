From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: actually document `lib.customisation.makeScope`
Date: Fri, 08 Mar 2024 11:16:07 +0000
Message-ID: <294194.c1985513507@nixpkgs.nixlore.dev>
In-Reply-To: <294194@nixpkgs.nixlore.dev>
References: <294194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294194#issuecomment-1985513507
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, and I'd rather avoid linking to something that is just jarring. That's in fact the reason I started this piece, because I'm in the process of migrating "the" callPackage tutorial to nix.dev and found reference documentation shockingly lacking. https://github.com/NixOS/nix.dev/pull/935

I'd drop a reference, but honestly I wouldn't know what to even write there, because for me splicing is effectively an undefined term at this point. I'd fix all of that, but it would take me heaps of time I don't have to get into the subject.

It seems not wrong not to mention things that are not explored well-enough to make sense. If people need it enough, the code will always represent itself correctly, while misleading documentation will just add a layer of confusion.
