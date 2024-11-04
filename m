From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dae: 0.7.4 -> 0.8.0
Date: Mon, 04 Nov 2024 15:14:42 +0000
Message-ID: <347962.c2454980902@nixpkgs.nixlore.dev>
In-Reply-To: <347962@nixpkgs.nixlore.dev>
References: <347962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347962#issuecomment-2454980902
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-347962-to-release-24.05 origin/release-24.05
cd .worktree/backport-347962-to-release-24.05
git switch --create backport-347962-to-release-24.05
git cherry-pick -x 522b1981eb60f05b7d744a40fec49229e0ff1a9e 543d7dc4bcfc96cae59db02a617132b497a9ab5d
```
