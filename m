From: "illode" <illode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: add option to import extra pools during stage 1
Date: Thu, 01 Aug 2024 23:38:28 +0000
Message-ID: <330302.c2264215517@nixpkgs.nixlore.dev>
In-Reply-To: <330302@nixpkgs.nixlore.dev>
References: <330302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330302#issuecomment-2264215517
X-GitHub-Login: illode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @illode Well that's unfortunate. I think we should go ahead and remove the mention of being able to use GUIDs for this from the option descriptions, and we should open an issue requesting future support for that.
> 
> > after adding a GUID all my recent NixOS generations had broken stage 2s. They all had the GUID import added retroactively
> 
> That... doesn't make any sense. That should definitely be a per-generation thing.

It doesn't make much sense to me either, but it's what happened. I just tried again and I can reproduce it. I assume I'm hitting some freak edge case. I'll see if I can find a simpler way to reproduce it (at some point soon-ish), since right now the steps would be very inconvenient for anyone else to follow.
