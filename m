From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.csound-expression-typed: unbreak
Date: Sun, 03 Dec 2023 13:26:34 +0000
Message-ID: <271229.c1837480477@nixpkgs.nixlore.dev>
In-Reply-To: <271229@nixpkgs.nixlore.dev>
References: <271229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271229#issuecomment-1837480477
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, the `csound-*` packages are all broken because of a dependency on `csound-expression-dynamic`, which is marked as broken in `broken.yaml`. You would need to fix that package before the other ones can be unbroken.

This has already been done, and is linked in the first post of this PR.

> (Also, it would be better if you could fix everything in a single PR, so as not to scatter the discussion.)

Will look into that. Still, `csound-*` can already be built after merging the existing 5 PRs.
