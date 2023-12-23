From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.8.3 -> 3.8.4
Date: Sat, 23 Dec 2023 10:23:13 +0000
Message-ID: <276104.c1868262729@nixpkgs.nixlore.dev>
In-Reply-To: <276104@nixpkgs.nixlore.dev>
References: <276104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276104#issuecomment-1868262729
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-276104-to-release-23.05 origin/release-23.05
cd .worktree/backport-276104-to-release-23.05
git switch --create backport-276104-to-release-23.05
git cherry-pick -x 5324b5601034d7d2090c4acdcddf1bdf08c25a73
```
