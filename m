From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove stnley
Date: Sat, 30 Nov 2024 01:37:20 +0000
Message-ID: <360275.c2508778054@nixpkgs.nixlore.dev>
In-Reply-To: <360275@nixpkgs.nixlore.dev>
References: <360275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360275#issuecomment-2508778054
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-360275-to-release-24.11 origin/release-24.11
cd .worktree/backport-360275-to-release-24.11
git switch --create backport-360275-to-release-24.11
git cherry-pick -x 6394be51d20ab357bad94de01160d4a6341bcc8c
```
