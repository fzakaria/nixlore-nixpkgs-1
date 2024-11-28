From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: 10.1.0 -> 10.1.1
Date: Thu, 28 Nov 2024 18:22:13 +0000
Message-ID: <359896.c2506621424@nixpkgs.nixlore.dev>
In-Reply-To: <359896@nixpkgs.nixlore.dev>
References: <359896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359896#issuecomment-2506621424
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-359896-to-release-24.11 origin/release-24.11
cd .worktree/backport-359896-to-release-24.11
git switch --create backport-359896-to-release-24.11
git cherry-pick -x f34a78551414deb7a8260f3660ae7142c4aab3dd
```
