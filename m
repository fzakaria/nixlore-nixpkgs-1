From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2024.10.23.14.49.stable_00 -> 0.2024.10.29.08.02.stable_02
Date: Sat, 02 Nov 2024 07:35:59 +0000
Message-ID: <352879.c2452907795@nixpkgs.nixlore.dev>
In-Reply-To: <352879@nixpkgs.nixlore.dev>
References: <352879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352879#issuecomment-2452907795
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-352879-to-release-24.05 origin/release-24.05
cd .worktree/backport-352879-to-release-24.05
git switch --create backport-352879-to-release-24.05
git cherry-pick -x e40b101a239f1b9da92ccaf7c397af62b7be9f21
```
