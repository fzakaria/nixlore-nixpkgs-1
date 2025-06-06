From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Fri, 06 Jun 2025 22:54:13 +0000
Message-ID: <308395.c2951132540@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#issuecomment-2951132540
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this still work after the recent SDL2 changes?

I think so? Game launched fine when i tested the executable last night. What changes are you thinking of?

> I am not sure how well the commit history is managed, I didn't look at it but I would be fine with squashing some of the commits together to make things easier when doing another rebase or so.

I tried to keep it fairly clean. like, it contains three separate major version upgrades and there were a bunch of patches that are no longer necessary. so all that could probably be squashed, but i still think just about every commit makes sense in isolation.
