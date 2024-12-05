From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: the prometheusConfig option isn't null by default
Date: Thu, 05 Dec 2024 14:10:15 +0000
Message-ID: <361778.c2520431677@nixpkgs.nixlore.dev>
In-Reply-To: <361778@nixpkgs.nixlore.dev>
References: <361778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361778#issuecomment-2520431677
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-361778-to-release-24.11 origin/release-24.11
cd .worktree/backport-361778-to-release-24.11
git switch --create backport-361778-to-release-24.11
git cherry-pick -x 534b77f8580eb3270c05291deb150c7d7db0324d
```
