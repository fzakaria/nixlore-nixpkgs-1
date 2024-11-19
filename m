From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.320.0 -> 2.321.0
Date: Tue, 19 Nov 2024 17:38:46 +0000
Message-ID: <356300.c2486350513@nixpkgs.nixlore.dev>
In-Reply-To: <356300@nixpkgs.nixlore.dev>
References: <356300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356300#issuecomment-2486350513
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-356300-to-release-24.05 origin/release-24.05
cd .worktree/backport-356300-to-release-24.05
git switch --create backport-356300-to-release-24.05
git cherry-pick -x db1d5cf76b0bf02854eb950abe3dc0642642162e
```
