From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wechat-uos: 4.0.0.21 -> 4.0.0.23
Date: Fri, 22 Nov 2024 11:32:46 +0000
Message-ID: <354378.c2493543899@nixpkgs.nixlore.dev>
In-Reply-To: <354378@nixpkgs.nixlore.dev>
References: <354378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354378#issuecomment-2493543899
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-354378-to-release-24.05 origin/release-24.05
cd .worktree/backport-354378-to-release-24.05
git switch --create backport-354378-to-release-24.05
git cherry-pick -x fd10acfd9427c5d497afc732a1f61e6935650095 21107d7bc10cc13e5a0af618fe30ff4a9ca32d97
```
