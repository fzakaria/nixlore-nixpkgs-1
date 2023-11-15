From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcodeIntel: 20230808 -> 20231114
Date: Wed, 15 Nov 2023 02:10:32 +0000
Message-ID: <267551.c1811690083@nixpkgs.nixlore.dev>
In-Reply-To: <267551@nixpkgs.nixlore.dev>
References: <267551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267551#issuecomment-1811690083
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-267551-to-release-23.05 origin/release-23.05
cd .worktree/backport-267551-to-release-23.05
git switch --create backport-267551-to-release-23.05
git cherry-pick -x c847da50e2925940e6d96d535280fc46beb159c2
```
