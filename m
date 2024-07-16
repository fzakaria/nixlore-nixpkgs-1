From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.manifestoo-core: 1.6 -> 1.7
Date: Tue, 16 Jul 2024 11:46:06 +0000
Message-ID: <327536.c2230689123@nixpkgs.nixlore.dev>
In-Reply-To: <327536@nixpkgs.nixlore.dev>
References: <327536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327536#issuecomment-2230689123
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-327536-to-release-24.05 origin/release-24.05
cd .worktree/backport-327536-to-release-24.05
git switch --create backport-327536-to-release-24.05
git cherry-pick -x d92dd651b4ad5aae9f34962bb311c711bd32b865
```
