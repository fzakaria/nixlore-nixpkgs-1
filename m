From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.21.1588 -> 0.21.1658
Date: Fri, 02 Feb 2024 11:21:07 +0000
Message-ID: <285679.c1923604455@nixpkgs.nixlore.dev>
In-Reply-To: <285679@nixpkgs.nixlore.dev>
References: <285679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285679#issuecomment-1923604455
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-285679-to-release-23.11 origin/release-23.11
cd .worktree/backport-285679-to-release-23.11
git switch --create backport-285679-to-release-23.11
git cherry-pick -x ce4e762a963c7a84e75242452878b5e5f4277d56
```
