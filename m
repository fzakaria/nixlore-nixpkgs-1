From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 03:02:20 +0000
Message-ID: <361573.c2516066591@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#issuecomment-2516066591
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> making people set an option that they'll behave well borders on bad parenting practices.

Yeah, perhaps it should just say something more to the effect of "Don't expect upstream support, you're on you're own if you choose to ignore this warning.".

The intention of this is twofold though; it's also to accentuate the fact that doing this is a really bad idea.

> Instead of telling people what not to do it would help to link people to descriptions of what they can do from where they are.

Note that the entire purpose of this is to prevent people from getting into that situation in the first place by informing them of the pitfall.

This doesn't change anything about what happens after someone fell into the pitfall; it doesn't apply to that case at all. It merely documents the fact that maintainers won't be able to help them out of it.

That'd be for another PR to improve.
