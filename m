From: "RCoeurjoly" <RCoeurjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub: change --replace to --replace-fail
Date: Sun, 25 Aug 2024 16:35:50 +0000
Message-ID: <337255.c2308917876@nixpkgs.nixlore.dev>
In-Reply-To: <337255@nixpkgs.nixlore.dev>
References: <337255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337255#issuecomment-2308917876
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be better to make a single treewide PR instead of one PR per package. Since those similar prs are flooding the pr list page.

I understand the concern about flooding the PR list. I initially created a single large PR with all changes (see [PR #337219](https://github.com/NixOS/nixpkgs/pull/337219)), but it seems too large to manage effectively.

What do you think about grouping several packages into a single PR instead of doing one huge treewide PR or individual PRs for each package? This would reduce the number of PRs while still keeping them manageable.

There are about 3,000 files to change, so I’m aiming for a balance between too many small PRs and one massive one.
