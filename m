From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opcr-policy: 0.2.14 -> 0.2.15
Date: Thu, 30 May 2024 16:55:21 +0000
Message-ID: <315753.c2140256523@nixpkgs.nixlore.dev>
In-Reply-To: <315753@nixpkgs.nixlore.dev>
References: <315753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315753#issuecomment-2140256523
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-315753-to-release-24.05 origin/release-24.05
cd .worktree/backport-315753-to-release-24.05
git switch --create backport-315753-to-release-24.05
git cherry-pick -x 7973cb9a7af6ba6ed9c933ff507e14c7ccba17da
```
