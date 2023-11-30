From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.devsense.*: bump
Date: Thu, 30 Nov 2023 05:20:36 +0000
Message-ID: <271040.c1833125823@nixpkgs.nixlore.dev>
In-Reply-To: <271040@nixpkgs.nixlore.dev>
References: <271040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271040#issuecomment-1833125823
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-271040-to-release-23.05 origin/release-23.05
cd .worktree/backport-271040-to-release-23.05
git switch --create backport-271040-to-release-23.05
git cherry-pick -x 7f1a76173f5276fc44b6e3aaca2041eb49ddbec2 898592c6937fd099e4943c96b990f96be98cbd89 50f8513e1f2bd45154b120a2ac9fc121dd66245d
```
