From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glasskube: fix missing bundles from npm
Date: Sun, 31 Mar 2024 16:30:51 +0000
Message-ID: <298338.c2028815445@nixpkgs.nixlore.dev>
In-Reply-To: <298338@nixpkgs.nixlore.dev>
References: <298338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298338#issuecomment-2028815445
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-298338-to-release-23.11 origin/release-23.11
cd .worktree/backport-298338-to-release-23.11
git switch --create backport-298338-to-release-23.11
git cherry-pick -x eb8ba567a7b1524a3e26aa2d591e68f0573c9fb5
```
