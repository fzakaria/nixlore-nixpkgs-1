From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 10.2.2 -> 10.2.3
Date: Tue, 02 Jan 2024 19:39:42 +0000
Message-ID: <275688.c1874463708@nixpkgs.nixlore.dev>
In-Reply-To: <275688@nixpkgs.nixlore.dev>
References: <275688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275688#issuecomment-1874463708
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-275688-to-release-23.11 origin/release-23.11
cd .worktree/backport-275688-to-release-23.11
git switch --create backport-275688-to-release-23.11
git cherry-pick -x 3eb45a22ca8795b9ef2e9805a5070908fd5f0098
```
