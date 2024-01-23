From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polypane: 17.0.0 -> 17.1.0
Date: Tue, 23 Jan 2024 22:11:41 +0000
Message-ID: <282028.c1907005560@nixpkgs.nixlore.dev>
In-Reply-To: <282028@nixpkgs.nixlore.dev>
References: <282028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282028#issuecomment-1907005560
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-282028-to-release-23.11 origin/release-23.11
cd .worktree/backport-282028-to-release-23.11
git switch --create backport-282028-to-release-23.11
git cherry-pick -x f07a54ac34d3ccc0e0cf3b7ed3a4d9391a8d7c6f
```
