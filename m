From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ungoogled-,}chromium: 120.0.6099.71 -> 120.0.6099.109
Date: Fri, 15 Dec 2023 04:13:39 +0000
Message-ID: <274298.c1857247818@nixpkgs.nixlore.dev>
In-Reply-To: <274298@nixpkgs.nixlore.dev>
References: <274298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274298#issuecomment-1857247818
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-274298-to-release-23.05 origin/release-23.05
cd .worktree/backport-274298-to-release-23.05
git switch --create backport-274298-to-release-23.05
git cherry-pick -x c29d53ba0fe8ed1f43abc7baca5ad7a60b0ea699 3644340b6e470140386de27e5789354e0ea0fbf1
```
