From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: 1.0.8 -> 1.1
Date: Tue, 10 Sep 2024 22:44:41 +0000
Message-ID: <341111.c2342292430@nixpkgs.nixlore.dev>
In-Reply-To: <341111@nixpkgs.nixlore.dev>
References: <341111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341111#issuecomment-2342292430
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-341111-to-release-24.05 origin/release-24.05
cd .worktree/backport-341111-to-release-24.05
git switch --create backport-341111-to-release-24.05
git cherry-pick -x 0206930c80f517e01b2745061f134b3601c4ffa3
```
