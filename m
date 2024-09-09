From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-{cli,gui}: 0.18.3.3 -> 0.18.3.4
Date: Mon, 09 Sep 2024 06:45:53 +0000
Message-ID: <340637.c2337261590@nixpkgs.nixlore.dev>
In-Reply-To: <340637@nixpkgs.nixlore.dev>
References: <340637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340637#issuecomment-2337261590
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-340637-to-release-24.05 origin/release-24.05
cd .worktree/backport-340637-to-release-24.05
git switch --create backport-340637-to-release-24.05
git cherry-pick -x 473b09f778493fbba693ac6ccb17df8a7c3ab016
```
