From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 8.10 -> 8.10.2
Date: Mon, 28 Oct 2024 09:36:46 +0000
Message-ID: <351437.c2441062098@nixpkgs.nixlore.dev>
In-Reply-To: <351437@nixpkgs.nixlore.dev>
References: <351437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351437#issuecomment-2441062098
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-351437-to-release-24.05 origin/release-24.05
cd .worktree/backport-351437-to-release-24.05
git switch --create backport-351437-to-release-24.05
git cherry-pick -x d88011ab4d73752232374976ac7f3ee9d35f111c
```
