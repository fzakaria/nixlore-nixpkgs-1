From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.emacsql: fix build for versions >= 20241115.1939
Date: Sat, 16 Nov 2024 16:21:30 +0000
Message-ID: <356376.c2480640479@nixpkgs.nixlore.dev>
In-Reply-To: <356376@nixpkgs.nixlore.dev>
References: <356376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356376#issuecomment-2480640479
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-356376-to-release-24.11 origin/release-24.11
cd .worktree/backport-356376-to-release-24.11
git switch --create backport-356376-to-release-24.11
git cherry-pick -x 5f5e87e442f42b00d0268584330f1097153ef24a
```
