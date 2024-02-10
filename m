From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parabolic: fix mainProgram
Date: Sat, 10 Feb 2024 13:34:43 +0000
Message-ID: <285968.c1937009106@nixpkgs.nixlore.dev>
In-Reply-To: <285968@nixpkgs.nixlore.dev>
References: <285968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285968#issuecomment-1937009106
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-285968-to-release-23.11 origin/release-23.11
cd .worktree/backport-285968-to-release-23.11
git switch --create backport-285968-to-release-23.11
git cherry-pick -x e83e8317cf7f90b2120745a3a6099e9c334b616b
```
