From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: uniqify files by inode number before stripping
Date: Sun, 26 May 2024 06:21:21 +0000
Message-ID: <314175.c2132082977@nixpkgs.nixlore.dev>
In-Reply-To: <314175@nixpkgs.nixlore.dev>
References: <314175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314175#issuecomment-2132082977
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-314175-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-314175-to-staging-24.05
git switch --create backport-314175-to-staging-24.05
git cherry-pick -x 4d6d293fad1a84b953e6decb32959425fb9d2043
```
