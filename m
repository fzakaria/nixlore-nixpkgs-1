From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2411: `lib` release notes
Date: Fri, 29 Nov 2024 23:03:46 +0000
Message-ID: <359887.c2508723485@nixpkgs.nixlore.dev>
In-Reply-To: <359887@nixpkgs.nixlore.dev>
References: <359887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359887#issuecomment-2508723485
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-359887-to-release-24.11 origin/release-24.11
cd .worktree/backport-359887-to-release-24.11
git switch --create backport-359887-to-release-24.11
git cherry-pick -x 64de6c47ca242f3dc0b2608a28e66ba76678edf4
```
