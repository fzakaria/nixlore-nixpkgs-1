From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.56.0 -> 1.56.1
Date: Tue, 02 Jan 2024 05:48:23 +0000
Message-ID: <274656.c1873641511@nixpkgs.nixlore.dev>
In-Reply-To: <274656@nixpkgs.nixlore.dev>
References: <274656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274656#issuecomment-1873641511
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-274656-to-release-23.11 origin/release-23.11
cd .worktree/backport-274656-to-release-23.11
git switch --create backport-274656-to-release-23.11
git cherry-pick -x 7a59ba289445c7915d1ba88c80780e0f94a6eceb
```
