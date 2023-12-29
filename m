From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-semver-checks: 0.26.0 -> 0.27.0
Date: Fri, 29 Dec 2023 10:49:31 +0000
Message-ID: <277468.c1871944262@nixpkgs.nixlore.dev>
In-Reply-To: <277468@nixpkgs.nixlore.dev>
References: <277468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277468#issuecomment-1871944262
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-277468-to-release-23.11 origin/release-23.11
cd .worktree/backport-277468-to-release-23.11
git switch --create backport-277468-to-release-23.11
git cherry-pick -x 1168d42391c50e10ab126774496b211fa8c33c47
```
