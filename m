From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neard: 0.18 -> 0.19-unstable-2024-07-02
Date: Sat, 07 Sep 2024 16:00:44 +0000
Message-ID: <337524.c2335692726@nixpkgs.nixlore.dev>
In-Reply-To: <337524@nixpkgs.nixlore.dev>
References: <337524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337524#issuecomment-2335692726
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-337524-to-release-24.05 origin/release-24.05
cd .worktree/backport-337524-to-release-24.05
git switch --create backport-337524-to-release-24.05
git cherry-pick -x 6986c2091f6ecde550279353f6847e7b5b1cfb58 e972a34acb84f2c594b999485edd5f7905560cc8
```
