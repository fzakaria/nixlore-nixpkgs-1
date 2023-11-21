From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.49.3 -> 0.50.0
Date: Tue, 21 Nov 2023 13:39:27 +0000
Message-ID: <268020.c1820945488@nixpkgs.nixlore.dev>
In-Reply-To: <268020@nixpkgs.nixlore.dev>
References: <268020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268020#issuecomment-1820945488
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-268020-to-release-23.05 origin/release-23.05
cd .worktree/backport-268020-to-release-23.05
git switch --create backport-268020-to-release-23.05
git cherry-pick -x 342b1ec9752b08cf268455fdb08397ed18b2d8a8
```
