From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Linux kernels 2024-08-05
Date: Sun, 11 Aug 2024 16:20:06 +0000
Message-ID: <332511.c2282810609@nixpkgs.nixlore.dev>
In-Reply-To: <332511@nixpkgs.nixlore.dev>
References: <332511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332511#issuecomment-2282810609
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-332511-to-release-24.05 origin/release-24.05
cd .worktree/backport-332511-to-release-24.05
git switch --create backport-332511-to-release-24.05
git cherry-pick -x 8e3985427b4f185a3209966fffa53913b6687e3c 24495350b32e4340e67c6fee59c2fe65093a3385
```
