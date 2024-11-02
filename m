From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: 1.0.0-rc.1 -> 1.0.0-rc.2
Date: Sat, 02 Nov 2024 11:45:32 +0000
Message-ID: <352582.c2452963729@nixpkgs.nixlore.dev>
In-Reply-To: <352582@nixpkgs.nixlore.dev>
References: <352582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352582#issuecomment-2452963729
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-352582-to-release-24.05 origin/release-24.05
cd .worktree/backport-352582-to-release-24.05
git switch --create backport-352582-to-release-24.05
git cherry-pick -x e049b3ce6e97c6e824734cff2855d1508c33c6e8
```
