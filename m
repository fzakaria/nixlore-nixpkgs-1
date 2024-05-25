From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.53 -> 0.0.54
Date: Sat, 25 May 2024 15:27:00 +0000
Message-ID: <312064.c2131308822@nixpkgs.nixlore.dev>
In-Reply-To: <312064@nixpkgs.nixlore.dev>
References: <312064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312064#issuecomment-2131308822
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-312064-to-release-23.11 origin/release-23.11
cd .worktree/backport-312064-to-release-23.11
git switch --create backport-312064-to-release-23.11
git cherry-pick -x 30b57e5a6514ffb6c39250208d2673043b36b597
```
