From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: fix build; python.senf: init at 1.5.0
Date: Mon, 12 Aug 2024 13:50:24 +0000
Message-ID: <333086.c2284048706@nixpkgs.nixlore.dev>
In-Reply-To: <333086@nixpkgs.nixlore.dev>
References: <333086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333086#issuecomment-2284048706
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cab404 Thanks for merging my PR.

<3 Thank you for working on it, I am glad that more than one person uses quodlibet in NixOS nowadays)

> I just tried to rebuild my system and ran into my own issue [#326924 (comment)](https://github.com/NixOS/nixpkgs/pull/326924#issuecomment-2227293337) again. I've looked into this a bit more and it gets fixed by [quodlibet/quodlibet@7b247a5](https://github.com/quodlibet/quodlibet/commit/7b247a5e0c39006c089efd38ca37e80b527baa23) (I think its non-deterministic because of an unsorted `os.walk` when trying to find plugins), so if you are going to move ahead and update to an unstable version, great! Otherwise, I will open a PR to add the above commit as a patch to fix my immediate issue.

I'll go ahead and rebase it — I think that supporting a patchset is more cumbersome than supporting a slow moving maintenance/porting master.
