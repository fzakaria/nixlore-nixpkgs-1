From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iterm2: 3.5.10 -> 3.5.11
Date: Sat, 04 Jan 2025 11:43:43 +0000
Message-ID: <370402.c2571263689@nixpkgs.nixlore.dev>
In-Reply-To: <370402@nixpkgs.nixlore.dev>
References: <370402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370402#issuecomment-2571263689
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370402-to-release-24.11 origin/release-24.11
cd .worktree/backport-370402-to-release-24.11
git switch --create backport-370402-to-release-24.11
git cherry-pick -x 2ce46489b3ebc4903355f05ab33f1458ed860b80
```
