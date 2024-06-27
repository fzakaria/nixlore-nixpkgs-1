From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 6.10-rc2 -> 6.10-rc3
Date: Thu, 27 Jun 2024 14:19:49 +0000
Message-ID: <318639.c2194832701@nixpkgs.nixlore.dev>
In-Reply-To: <318639@nixpkgs.nixlore.dev>
References: <318639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318639#issuecomment-2194832701
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-318639-to-release-24.05 origin/release-24.05
cd .worktree/backport-318639-to-release-24.05
git switch --create backport-318639-to-release-24.05
git cherry-pick -x c0079b0d8a3362e175515253a4aae05a9a66f9b2
```
