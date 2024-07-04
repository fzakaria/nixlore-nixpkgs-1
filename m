From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.22.0 -> 1.22.1
Date: Thu, 04 Jul 2024 23:07:27 +0000
Message-ID: <324563.c2209630705@nixpkgs.nixlore.dev>
In-Reply-To: <324563@nixpkgs.nixlore.dev>
References: <324563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324563#issuecomment-2209630705
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-324563-to-release-24.05 origin/release-24.05
cd .worktree/backport-324563-to-release-24.05
git switch --create backport-324563-to-release-24.05
git cherry-pick -x b42d46629b73702962004ce62f47c6dbf6352484
```
