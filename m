From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: 1.72 -> 1.73
Date: Sat, 24 Aug 2024 12:36:10 +0000
Message-ID: <335784.c2308379977@nixpkgs.nixlore.dev>
In-Reply-To: <335784@nixpkgs.nixlore.dev>
References: <335784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335784#issuecomment-2308379977
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-335784-to-release-24.05 origin/release-24.05
cd .worktree/backport-335784-to-release-24.05
git switch --create backport-335784-to-release-24.05
git cherry-pick -x 4e8b1b96ef6f8207517316b80e75dccc17c65594 3ab95873a8e7137e194f9bf36f8f5acd2cd92be8
```
