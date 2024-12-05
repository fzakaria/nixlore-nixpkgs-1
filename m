From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: 2.11.18 -> 2.11.19
Date: Thu, 05 Dec 2024 14:29:26 +0000
Message-ID: <361891.c2520479891@nixpkgs.nixlore.dev>
In-Reply-To: <361891@nixpkgs.nixlore.dev>
References: <361891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361891#issuecomment-2520479891
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-361891-to-release-24.11 origin/release-24.11
cd .worktree/backport-361891-to-release-24.11
git switch --create backport-361891-to-release-24.11
git cherry-pick -x bb0c302eaee043c5bf0968b85bd190fcd8ae12a9
```
