From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etlegacy: 2.81.1 -> 2.82.0
Date: Sun, 10 Mar 2024 10:11:34 +0000
Message-ID: <294681.c1987171408@nixpkgs.nixlore.dev>
In-Reply-To: <294681@nixpkgs.nixlore.dev>
References: <294681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294681#issuecomment-1987171408
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-294681-to-release-23.11 origin/release-23.11
cd .worktree/backport-294681-to-release-23.11
git switch --create backport-294681-to-release-23.11
git cherry-pick -x 1ed8115902bb753913d7a3fa179e9212db6dcb58
```
