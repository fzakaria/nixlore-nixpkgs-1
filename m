From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: set 29 as default version and remove 28
Date: Thu, 30 Nov 2023 12:22:17 +0000
Message-ID: <270558.c1833664440@nixpkgs.nixlore.dev>
In-Reply-To: <270558@nixpkgs.nixlore.dev>
References: <270558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270558#issuecomment-1833664440
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's always a little something broken.  Emacs is a huge ecosystem, so that's pretty much a given.

Defaulting to 29 does not break more packages than 28 after https://github.com/NixOS/nixpkgs/pull/270810 and https://github.com/NixOS/nixpkgs/pull/270555 are merged.

I do not think we should consider packages not in Nixpkgs.

> We could technically probably go as low as 26 or 27 without any trouble whatsoever

Maintenance burden is a thing.

> I think it's better to give the affected users a bit more time on this.

While it is good for affected users, it increases the maintenance burden.

As a trade-off, I propose that we only backport the commit of changing default Emacs version after we merge these two commits.
