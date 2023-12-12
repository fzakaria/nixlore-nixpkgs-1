From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athens: 0.12.1 -> 0.13.0
Date: Tue, 12 Dec 2023 18:50:04 +0000
Message-ID: <273736.c1852619720@nixpkgs.nixlore.dev>
In-Reply-To: <273736@nixpkgs.nixlore.dev>
References: <273736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273736#issuecomment-1852619720
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-273736-to-release-23.11 origin/release-23.11
cd .worktree/backport-273736-to-release-23.11
git switch --create backport-273736-to-release-23.11
git cherry-pick -x 19c4cb1dd735aced526033902c8f5cd49b4c2d97
```
