From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: 2.0.5 -> 2.0.6
Date: Sun, 27 Oct 2024 19:46:23 +0000
Message-ID: <351671.c2440152026@nixpkgs.nixlore.dev>
In-Reply-To: <351671@nixpkgs.nixlore.dev>
References: <351671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351671#issuecomment-2440152026
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-351671-to-release-24.05 origin/release-24.05
cd .worktree/backport-351671-to-release-24.05
git switch --create backport-351671-to-release-24.05
git cherry-pick -x fbd58d880ea9d906f582c6b73ca358608ee55eb1
```
