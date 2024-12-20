From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: 1.14.7 -> 1.14.8
Date: Fri, 20 Dec 2024 22:45:36 +0000
Message-ID: <366775.c2557849235@nixpkgs.nixlore.dev>
In-Reply-To: <366775@nixpkgs.nixlore.dev>
References: <366775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366775#issuecomment-2557849235
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-366775-to-release-24.11 origin/release-24.11
cd .worktree/backport-366775-to-release-24.11
git switch --create backport-366775-to-release-24.11
git cherry-pick -x 3ae9a84595cf4c53a9d10ffd5030132dbfbca4ae
```
