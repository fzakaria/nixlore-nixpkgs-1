From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20240115 -> 20240220
Date: Tue, 20 Feb 2024 16:39:06 +0000
Message-ID: <290216.c1954611390@nixpkgs.nixlore.dev>
In-Reply-To: <290216@nixpkgs.nixlore.dev>
References: <290216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290216#issuecomment-1954611390
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-290216-to-release-23.11 origin/release-23.11
cd .worktree/backport-290216-to-release-23.11
git switch --create backport-290216-to-release-23.11
git cherry-pick -x 8363e9657fe4333e9f728cb32bedbb3762debd64
```
