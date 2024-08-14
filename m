From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Add patches for 2 runtime crashes
Date: Wed, 14 Aug 2024 02:24:46 +0000
Message-ID: <334275.c2287713191@nixpkgs.nixlore.dev>
In-Reply-To: <334275@nixpkgs.nixlore.dev>
References: <334275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334275#issuecomment-2287713191
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-334275-to-release-24.05 origin/release-24.05
cd .worktree/backport-334275-to-release-24.05
git switch --create backport-334275-to-release-24.05
git cherry-pick -x 6db7ec170400f2ea1ff5c5df9ed7c3902e29192c e0751fa3ba2f4c1d255fce1456b7579d75be7a9b
```
