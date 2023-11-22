From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidcheck: Build shared/static following defaults
Date: Wed, 22 Nov 2023 14:52:32 +0000
Message-ID: <269064.c1822919782@nixpkgs.nixlore.dev>
In-Reply-To: <269064@nixpkgs.nixlore.dev>
References: <269064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269064#issuecomment-1822919782
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-269064-to-release-23.05 origin/release-23.05
cd .worktree/backport-269064-to-release-23.05
git switch --create backport-269064-to-release-23.05
git cherry-pick -x b2b9257186c568bae937c09b36067cd6b3448f2a 98bdc2b3bb7ac42173cbe2033b91f849307a4737
```
