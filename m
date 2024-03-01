From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage_0_8: 0.8.5 -> 0.8.6, garage: 0.9.1 -> 0.9.2
Date: Fri, 01 Mar 2024 20:22:10 +0000
Message-ID: <292619.c1973861013@nixpkgs.nixlore.dev>
In-Reply-To: <292619@nixpkgs.nixlore.dev>
References: <292619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292619#issuecomment-1973861013
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-292619-to-release-23.11 origin/release-23.11
cd .worktree/backport-292619-to-release-23.11
git switch --create backport-292619-to-release-23.11
git cherry-pick -x 19bfc60e9f564194ad00508c578c7e1a329056f5 b041481ef31d70e2728fa4c97a80ec6ae131ca19 4ffb9ba70757d3ba610129ed4d5ba449883bdc4c
```
