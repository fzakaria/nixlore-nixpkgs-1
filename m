From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pocket-casts: 0.7.0 -> 0.8.0
Date: Sun, 20 Oct 2024 22:35:15 +0000
Message-ID: <336506.c2425263408@nixpkgs.nixlore.dev>
In-Reply-To: <336506@nixpkgs.nixlore.dev>
References: <336506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336506#issuecomment-2425263408
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-336506-to-release-24.05 origin/release-24.05
cd .worktree/backport-336506-to-release-24.05
git switch --create backport-336506-to-release-24.05
git cherry-pick -x 94b71765fc45f726163720c3d7261348082c986a 1d750cd8a267326f777d6b6552977bd4f74eed55
```
