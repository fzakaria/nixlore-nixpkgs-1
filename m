From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_30: 1.30.6+k3s1 -> 1.30.7+k3s1
Date: Sun, 15 Dec 2024 16:10:28 +0000
Message-ID: <363993.c2543932242@nixpkgs.nixlore.dev>
In-Reply-To: <363993@nixpkgs.nixlore.dev>
References: <363993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363993#issuecomment-2543932242
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-363993-to-release-24.11 origin/release-24.11
cd .worktree/backport-363993-to-release-24.11
git switch --create backport-363993-to-release-24.11
git cherry-pick -x 09bba44a0a1fffc806e32cac1173ec416e780dbe
```
