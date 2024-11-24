From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipe: 0.24.2 -> 1.0.0
Date: Sun, 24 Nov 2024 09:08:37 +0000
Message-ID: <357207.c2495882547@nixpkgs.nixlore.dev>
In-Reply-To: <357207@nixpkgs.nixlore.dev>
References: <357207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357207#issuecomment-2495882547
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-357207-to-release-24.05 origin/release-24.05
cd .worktree/backport-357207-to-release-24.05
git switch --create backport-357207-to-release-24.05
git cherry-pick -x 69e0b18a2c62214d1bd94fa945ceb2cb51be24c5
```
