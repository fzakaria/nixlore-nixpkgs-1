From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add slow domain
Date: Tue, 03 Jun 2025 08:54:58 +0000
Message-ID: <381789.c2934210916@nixpkgs.nixlore.dev>
In-Reply-To: <381789@nixpkgs.nixlore.dev>
References: <381789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381789#issuecomment-2934210916
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hiding behind the number of approvals from people who have no contributions to Postfix in nixpkgs

Admittedly, I do not even use this module so I tagged some users who use the service for their opinion.

As commiters we regularly get tagged in PRs for review and request for merge. Sometimes when we are not familiar with the module, we review the patches by checking the diff, running some tests if they are available and mostly defer to approvals by maintainers or users of the module. If requirements for a commiter to merge a PR was "being an active user of the package/module", Nixpkgs would have slowed down considerably.

> discussion apparently could not be completed before a merge

The turnaround time from PR submission and merge is 75 days. We could have let this one sit out more further, but I personally believe in a fast review approach and mild optimistic merging (a bit controversial) for better contributor experience.[^1]

I don't think we should dogpile on @drupol, we are all humans after all. If there are objections, revert requests can be made and we can discuss it.

[^1]: https://hintjens.gitbooks.io/social-architecture/content/chapter4.html
