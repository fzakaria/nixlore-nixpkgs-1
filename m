From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: 11.5.0 -> 11.5.1
Date: Wed, 18 Dec 2024 09:03:20 +0000
Message-ID: <366073.c2550748986@nixpkgs.nixlore.dev>
In-Reply-To: <366073@nixpkgs.nixlore.dev>
References: <366073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366073#issuecomment-2550748986
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-366073-to-release-24.11 origin/release-24.11
cd .worktree/backport-366073-to-release-24.11
git switch --create backport-366073-to-release-24.11
git cherry-pick -x d8a61d2b794443d89acb73344b84712d5dd71338
```
