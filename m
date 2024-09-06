From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: 11.17.5 -> 11.17.7
Date: Fri, 06 Sep 2024 08:23:19 +0000
Message-ID: <337429.c2333515507@nixpkgs.nixlore.dev>
In-Reply-To: <337429@nixpkgs.nixlore.dev>
References: <337429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337429#issuecomment-2333515507
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-337429-to-release-24.05 origin/release-24.05
cd .worktree/backport-337429-to-release-24.05
git switch --create backport-337429-to-release-24.05
git cherry-pick -x a694040e17f8795c68164b202fcc6e27460d9332 d6566228e9ec541f58439ed1ffced634ff9f398f
```
