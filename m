From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] **/README.md: one sentence per line
Date: Sun, 29 Jun 2025 17:44:52 +0000
Message-ID: <421062.c3016911111@nixpkgs.nixlore.dev>
In-Reply-To: <421062@nixpkgs.nixlore.dev>
References: <421062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421062#issuecomment-3016911111
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would it be worth adding the change to git-blame-ignore-revs? If so, maybe squashing into a single `treewide` would make sense.
> 
> Oh yeah, will do.

I left the ci/.github readmes in separate commits to easily backport them (otherwise we run risk of conflicts for future automated backports for CI)
