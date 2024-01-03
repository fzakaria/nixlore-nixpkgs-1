From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtbase: update to latest patchset, includes CVE-2023-51714 fix
Date: Wed, 03 Jan 2024 07:50:55 +0000
Message-ID: <278442.c1874966748@nixpkgs.nixlore.dev>
In-Reply-To: <278442@nixpkgs.nixlore.dev>
References: <278442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278442#issuecomment-1874966748
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-278442-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-278442-to-staging-23.11
git switch --create backport-278442-to-staging-23.11
git cherry-pick -x ca1c914e621624f522ade6fccc9dd70505da4f9c
```
