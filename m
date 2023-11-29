From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] python311Packages.astropy-healpix: upstream patch to fix darwin build
Date: Wed, 29 Nov 2023 13:59:39 +0000
Message-ID: <270883.c1831948869@nixpkgs.nixlore.dev>
In-Reply-To: <270883@nixpkgs.nixlore.dev>
References: <270883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270883#issuecomment-1831948869
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unrelated to this change but have one more PR that would be good to get in. #270016 uses the wrong BLAS library on darwin causing it to segfault -- the PR fixes it. it's a convex optimization library used by a bunch of other packages.
