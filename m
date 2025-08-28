From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.astropy-helpers: fix build for py312+; python3Packages.astroquery: fix build
Date: Thu, 28 Aug 2025 13:58:40 +0000
Message-ID: <424335.c3233618352@nixpkgs.nixlore.dev>
In-Reply-To: <424335@nixpkgs.nixlore.dev>
References: <424335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424335#issuecomment-3233618352
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't see the point of porting this package to new python versions, since is has been deprecated upstream. See my comment here: [#424288 (comment)](https://github.com/NixOS/nixpkgs/issues/424288#issuecomment-3149840237)

It is still in use by astroquery. I see that there's a different upstream there now, so we could potentially use that.
