From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prow: unstable-2020-04-01 -> 0-unstable-2024-08-27
Date: Wed, 04 Sep 2024 16:26:18 +0000
Message-ID: <338144.c2329506027@nixpkgs.nixlore.dev>
In-Reply-To: <338144@nixpkgs.nixlore.dev>
References: <338144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338144#issuecomment-2329506027
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-338144-to-release-24.05 origin/release-24.05
cd .worktree/backport-338144-to-release-24.05
git switch --create backport-338144-to-release-24.05
git cherry-pick -x d603c386f939a30c45205fbcdda550e4be14770b 13419f08762836e22952968c82a10ff59176b72c
```
