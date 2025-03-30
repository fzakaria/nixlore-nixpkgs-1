From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sql-formatter: 15.4.11 -> 15.5.2
Date: Sun, 30 Mar 2025 19:16:25 +0000
Message-ID: <394589.c2764705221@nixpkgs.nixlore.dev>
In-Reply-To: <394589@nixpkgs.nixlore.dev>
References: <394589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394589#issuecomment-2764705221
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394589-to-release-24.11 origin/release-24.11
cd .worktree/backport-394589-to-release-24.11
git switch --create backport-394589-to-release-24.11
git cherry-pick -x d976d3823516bc5217229c981e638cdbee81f2a4
```
