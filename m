From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.91.1 -> 1.92.0
Date: Fri, 02 Aug 2024 04:54:32 +0000
Message-ID: <331611.c2264551343@nixpkgs.nixlore.dev>
In-Reply-To: <331611@nixpkgs.nixlore.dev>
References: <331611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331611#issuecomment-2264551343
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331611-to-release-24.05 origin/release-24.05
cd .worktree/backport-331611-to-release-24.05
git switch --create backport-331611-to-release-24.05
git cherry-pick -x 9eb2dbb737084d854b62992cf817277584b7e84d
```
