From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensc: 0.25.1 -> 0.26.0
Date: Thu, 14 Nov 2024 00:47:02 +0000
Message-ID: <345666.c2475119589@nixpkgs.nixlore.dev>
In-Reply-To: <345666@nixpkgs.nixlore.dev>
References: <345666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345666#issuecomment-2475119589
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-345666-to-release-24.05 origin/release-24.05
cd .worktree/backport-345666-to-release-24.05
git switch --create backport-345666-to-release-24.05
git cherry-pick -x e6e7bee101691e6bd930e821a5284ca9de3e8f3b 2c2e671e7b1a80a38b69477ea0d984250fe0a215
```
