From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.0.20 -> 7.0.22
Date: Fri, 25 Oct 2024 11:09:59 +0000
Message-ID: <350707.c2437510413@nixpkgs.nixlore.dev>
In-Reply-To: <350707@nixpkgs.nixlore.dev>
References: <350707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350707#issuecomment-2437510413
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-350707-to-release-24.05 origin/release-24.05
cd .worktree/backport-350707-to-release-24.05
git switch --create backport-350707-to-release-24.05
git cherry-pick -x 299522b78a546b0238861cdad93f340f0b62b8fd
```
