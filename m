From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-solanum: 5.0.0 -> 6.0.0
Date: Sat, 19 Apr 2025 12:23:08 +0000
Message-ID: <397729.c2816687371@nixpkgs.nixlore.dev>
In-Reply-To: <397729@nixpkgs.nixlore.dev>
References: <397729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397729#issuecomment-2816687371
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-397729-to-release-24.11 origin/release-24.11
cd .worktree/backport-397729-to-release-24.11
git switch --create backport-397729-to-release-24.11
git cherry-pick -x a00e9a3ac0cb59a91af811dfc5292fa05f840a85 da9f701b1825e03a53ca9af61bcdaa107468b3b8
```
