From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 6.8.3381.48 -> 6.8.3381.53
Date: Tue, 20 Aug 2024 19:54:43 +0000
Message-ID: <332105.c2299653681@nixpkgs.nixlore.dev>
In-Reply-To: <332105@nixpkgs.nixlore.dev>
References: <332105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332105#issuecomment-2299653681
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-332105-to-release-24.05 origin/release-24.05
cd .worktree/backport-332105-to-release-24.05
git switch --create backport-332105-to-release-24.05
git cherry-pick -x 167c21d3906a5e715732e821ebd31d993a8a7281
```
