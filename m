From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3: disable tests
Date: Sat, 11 May 2024 14:15:31 +0000
Message-ID: <310421.c2105837885@nixpkgs.nixlore.dev>
In-Reply-To: <310421@nixpkgs.nixlore.dev>
References: <310421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310421#issuecomment-2105837885
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-310421-to-release-23.11 origin/release-23.11
cd .worktree/backport-310421-to-release-23.11
git switch --create backport-310421-to-release-23.11
git cherry-pick -x b7b5775f93524cf99e5eae6b99090ff25b13ff83
```
