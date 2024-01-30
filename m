From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ad-miner: 0.6.0 -> 1.0.0, python311Packages.neo4j: refactor
Date: Tue, 30 Jan 2024 23:41:46 +0000
Message-ID: <281300.c1918098342@nixpkgs.nixlore.dev>
In-Reply-To: <281300@nixpkgs.nixlore.dev>
References: <281300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281300#issuecomment-1918098342
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-281300-to-release-23.11 origin/release-23.11
cd .worktree/backport-281300-to-release-23.11
git switch --create backport-281300-to-release-23.11
git cherry-pick -x 34df71bf347784e1d99905b83fc302534ccd9def 0838d4b8ad0acc015a4ad0b43d7e31a416d007c8
```
