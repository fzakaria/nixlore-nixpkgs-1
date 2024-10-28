From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg123: 1.32.7 -> 1.32.8
Date: Mon, 28 Oct 2024 10:28:14 +0000
Message-ID: <351584.c2441185444@nixpkgs.nixlore.dev>
In-Reply-To: <351584@nixpkgs.nixlore.dev>
References: <351584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351584#issuecomment-2441185444
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-351584-to-release-24.05 origin/release-24.05
cd .worktree/backport-351584-to-release-24.05
git switch --create backport-351584-to-release-24.05
git cherry-pick -x 1472acd79c091d5f481b039867c450e74e4224af
```
