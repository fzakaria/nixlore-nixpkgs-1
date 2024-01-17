From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envfs: 1.0.2 -> 1.0.3
Date: Wed, 17 Jan 2024 19:50:47 +0000
Message-ID: <277553.c1896567386@nixpkgs.nixlore.dev>
In-Reply-To: <277553@nixpkgs.nixlore.dev>
References: <277553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277553#issuecomment-1896567386
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-277553-to-release-23.11 origin/release-23.11
cd .worktree/backport-277553-to-release-23.11
git switch --create backport-277553-to-release-23.11
git cherry-pick -x 4d96a0f96f69eeb26e058417441f93638c2a9e9a
```
