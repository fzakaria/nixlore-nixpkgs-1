From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lvm2: 2.03.23 -> 2.03.25
Date: Fri, 31 May 2024 17:11:55 +0000
Message-ID: <312314.c2142669746@nixpkgs.nixlore.dev>
In-Reply-To: <312314@nixpkgs.nixlore.dev>
References: <312314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312314#issuecomment-2142669746
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> kvdo build seems to fail

I've looked into this a bit and it seems like kvdo was finally upstreamed in 6.9 (https://github.com/torvalds/linux/commit/a3957b1f3ec9ec78dd33422f3a8b4ee6781d8e3b and follow-ups).

So maybe we should just drop the kvdo package and advise people to use a new kernel.

But it seems like `vdo` should also be updated here and maybe we need a bunch of other adjustments.

Not sure I'll be able to dedicate the time needed for this, anytime soon.
