From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: add CVE-2024-9680 as a known vulnerability to Firefox forks
Date: Wed, 09 Oct 2024 23:08:44 +0000
Message-ID: <347601.c2403589377@nixpkgs.nixlore.dev>
In-Reply-To: <347601@nixpkgs.nixlore.dev>
References: <347601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347601#issuecomment-2403589377
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-347601-to-release-24.05 origin/release-24.05
cd .worktree/backport-347601-to-release-24.05
git switch --create backport-347601-to-release-24.05
git cherry-pick -x b119e084e6d09367fe4fe84f4f384be90cbb6421 73223431f76e311407b0e5ede9e8fceb11dc5e50
```
