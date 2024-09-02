From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss_latest: 3.103 -> 3.104
Date: Mon, 02 Sep 2024 20:21:38 +0000
Message-ID: <339007.c2325270636@nixpkgs.nixlore.dev>
In-Reply-To: <339007@nixpkgs.nixlore.dev>
References: <339007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339007#issuecomment-2325270636
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-339007-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-339007-to-staging-24.05
git switch --create backport-339007-to-staging-24.05
git cherry-pick -x 611ad1cb6f46fa2e3358cc98d441ca524b030ba1 4fd0cbfb5bf2c664d5bf845cd125975dbafc0427
```
