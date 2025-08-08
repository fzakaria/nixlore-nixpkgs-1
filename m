From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker: drop
Date: Fri, 08 Aug 2025 07:48:46 +0000
Message-ID: <424038.c3166896878@nixpkgs.nixlore.dev>
In-Reply-To: <424038@nixpkgs.nixlore.dev>
References: <424038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424038#issuecomment-3166896878
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And even when ignoring the whole "but if it's a niche of 5 people it's probably too small" policy and working towards keeping this is nixpkgs by suggesting to vendor a lockfile until some proper bun fetcher is made available, its sole maintainer says that they would effectively stop maintaining it ("but don't expect me to support it").

I actually meant "don't expect me to be favourable towards this change". Sorry for my bad choice of words. In a way, I consider generating and keeping lock-files in nixpkgs to be a bit of an issue, since it
1. Increases the size of nixpkgs
2. Makes updating the package non-trivial due to custom lockfile generation
3. Requires bloated auto update scripts (that still need to be written) 
4. Doesn't patch but overwrites something in the repo.

If it needs to be done before the PR for the bun fetcher I would still keep maintaining it but updates might take longer.
