From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jadx: 1.4.7 -> 1.5.0
Date: Thu, 01 Aug 2024 14:27:29 +0000
Message-ID: <331397.c2263218531@nixpkgs.nixlore.dev>
In-Reply-To: <331397@nixpkgs.nixlore.dev>
References: <331397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331397#issuecomment-2263218531
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331397-to-release-24.05 origin/release-24.05
cd .worktree/backport-331397-to-release-24.05
git switch --create backport-331397-to-release-24.05
git cherry-pick -x 44619227fe5ba984b90d5f3bb2ffe6006d78957e 7dbeba27ae198dfe4865b9c8aa5356b0f7bc252f f98048899bf1d1087fffcd3e0a254f5cd75d84c3
```
