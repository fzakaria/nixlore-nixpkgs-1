From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_7: 7.6.3 -> 7.6.4
Date: Sat, 10 Feb 2024 11:47:34 +0000
Message-ID: <286511.c1936983690@nixpkgs.nixlore.dev>
In-Reply-To: <286511@nixpkgs.nixlore.dev>
References: <286511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286511#issuecomment-1936983690
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-286511-to-release-23.11 origin/release-23.11
cd .worktree/backport-286511-to-release-23.11
git switch --create backport-286511-to-release-23.11
git cherry-pick -x 083c74020aedbd54f8d71b3ade009bdf4f6ca731
```
