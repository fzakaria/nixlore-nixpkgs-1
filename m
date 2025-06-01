From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] vivaldi: 7.4.3684.38 -> 7.4.3684.43
Date: Sun, 01 Jun 2025 19:46:28 +0000
Message-ID: <412755.c2927770911@nixpkgs.nixlore.dev>
In-Reply-To: <412755@nixpkgs.nixlore.dev>
References: <412755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412755#issuecomment-2927770911
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-412755-to-release-24.11 origin/release-24.11
cd .worktree/backport-412755-to-release-24.11
git switch --create backport-412755-to-release-24.11
git cherry-pick -x ee8bbcb73ba53f9a21d65796b3d3ae8f86334b86 c76d1f0cda05cedf85ce287af0a6262fe445777a 3ec2c6ffcdb447057303558ee26469586dfad431 473c26df78c8bf136d0d6f5493e730ef377ca2cd
```
