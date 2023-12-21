From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: change platforms to x86_64-linux only
Date: Thu, 21 Dec 2023 16:09:31 +0000
Message-ID: <275819.c1866577159@nixpkgs.nixlore.dev>
In-Reply-To: <275819@nixpkgs.nixlore.dev>
References: <275819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275819#issuecomment-1866577159
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-275819-to-release-23.11 origin/release-23.11
cd .worktree/backport-275819-to-release-23.11
git switch --create backport-275819-to-release-23.11
git cherry-pick -x 6ce1bc17b65ce6effcce0ae9405889a6a2810feb 701dae72f54684ecb2d3d89e5cbd0556a9d6e289
```
