From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remind: use gitUpdater
Date: Wed, 11 Dec 2024 13:06:31 +0000
Message-ID: <360976.c2535941440@nixpkgs.nixlore.dev>
In-Reply-To: <360976@nixpkgs.nixlore.dev>
References: <360976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360976#issuecomment-2535941440
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would the current maintainers feel about me also becoming a maintainer for this package?
This would allow me to merge updates through r-ryantm created update PRs.

I'd be very happy for you to become a maintainer -- realistically I'm no longer a maintainer here, I don't use remind anymore (not that I have a replacement, my life is just chaos).  Or even other packages in nixpkgs, due to time/energy. I don't think it will give you merge permissions though -- I don't have merge permissions for nixpkgs, I think that is a separate github thing. I see you have already done remind updates https://github.com/NixOS/nixpkgs/pull/356987

> Just learned from a link to this comment that r-ryantm may be able to update this package with only the src changes from this PR.

Possibly, I'm not sure, the issue might be that this is a `mkTclDerivation` so might still need the updater script.
