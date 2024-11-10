From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-list: establish java team
Date: Sun, 10 Nov 2024 18:15:28 +0000
Message-ID: <352938.c2466833221@nixpkgs.nixlore.dev>
In-Reply-To: <352938@nixpkgs.nixlore.dev>
References: <352938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352938#issuecomment-2466833221
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-352938-to-release-24.05 origin/release-24.05
cd .worktree/backport-352938-to-release-24.05
git switch --create backport-352938-to-release-24.05
git cherry-pick -x c04d7170e047829f03c514abb5a1aa98f58f7b80
```
