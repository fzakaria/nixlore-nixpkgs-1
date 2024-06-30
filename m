From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: 4.9.4-unstable-2024-05-28 -> 4.9.5
Date: Sun, 30 Jun 2024 08:46:54 +0000
Message-ID: <322688.c2198485105@nixpkgs.nixlore.dev>
In-Reply-To: <322688@nixpkgs.nixlore.dev>
References: <322688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322688#issuecomment-2198485105
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-322688-to-release-24.05 origin/release-24.05
cd .worktree/backport-322688-to-release-24.05
git switch --create backport-322688-to-release-24.05
git cherry-pick -x 75b45fc1d7eb99704a8a6b7d1dec41870243b45a
```
