From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] perl: 5.38.0 -> 5.38.2, 5.36.1 -> 5.36.3, perl-cross: 1.5 -> 84db4c71
Date: Thu, 30 Nov 2023 16:21:14 +0000
Message-ID: <269996.c1834097318@nixpkgs.nixlore.dev>
In-Reply-To: <269996@nixpkgs.nixlore.dev>
References: <269996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269996#issuecomment-1834097318
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.05
git worktree add -d .worktree/backport-269996-to-staging-23.05 origin/staging-23.05
cd .worktree/backport-269996-to-staging-23.05
git switch --create backport-269996-to-staging-23.05
git cherry-pick -x a18b35ae5bba71286ecde1bf7abe157106fc69ab 8aac6da1c3df78bd6b53fd6811c7ceb82e2a912d 962570502025732acf10f2101ae94cb882eca61e
```
