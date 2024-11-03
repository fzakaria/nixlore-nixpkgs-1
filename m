From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: fix darwin extension `.App` -> `.app`
Date: Sun, 03 Nov 2024 14:18:30 +0000
Message-ID: <353221.c2453444407@nixpkgs.nixlore.dev>
In-Reply-To: <353221@nixpkgs.nixlore.dev>
References: <353221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353221#issuecomment-2453444407
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-353221-to-release-24.05 origin/release-24.05
cd .worktree/backport-353221-to-release-24.05
git switch --create backport-353221-to-release-24.05
git cherry-pick -x 6fde6162a2daae62f2e5808918ea19c1c97b51d2
```
