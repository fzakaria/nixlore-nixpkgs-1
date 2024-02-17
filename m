From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelfed: 0.11.11 -> 0.11.12
Date: Sat, 17 Feb 2024 03:14:37 +0000
Message-ID: <289392.c1949623342@nixpkgs.nixlore.dev>
In-Reply-To: <289392@nixpkgs.nixlore.dev>
References: <289392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289392#issuecomment-1949623342
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-289392-to-release-23.11 origin/release-23.11
cd .worktree/backport-289392-to-release-23.11
git switch --create backport-289392-to-release-23.11
git cherry-pick -x f7312b7cf40409019822f4d6942733c1c7795209
```
