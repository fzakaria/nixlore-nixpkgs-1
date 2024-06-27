From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions: bump patch releases
Date: Thu, 27 Jun 2024 18:07:12 +0000
Message-ID: <322886.c2195360352@nixpkgs.nixlore.dev>
In-Reply-To: <322886@nixpkgs.nixlore.dev>
References: <322886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322886#issuecomment-2195360352
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-322886-to-release-23.11 origin/release-23.11
cd .worktree/backport-322886-to-release-23.11
git switch --create backport-322886-to-release-23.11
git cherry-pick -x 144ac0d7fc16609847d957d53a715d393caaeef2
```
