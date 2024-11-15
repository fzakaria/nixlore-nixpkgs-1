From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metadata: Update ffmpeg-next dependency
Date: Fri, 15 Nov 2024 21:12:00 +0000
Message-ID: <354121.c2479932578@nixpkgs.nixlore.dev>
In-Reply-To: <354121@nixpkgs.nixlore.dev>
References: <354121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354121#issuecomment-2479932578
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-354121-to-release-24.05 origin/release-24.05
cd .worktree/backport-354121-to-release-24.05
git switch --create backport-354121-to-release-24.05
git cherry-pick -x b45392ecb998cf3d2aea426ac629f52af986dc2c
```
