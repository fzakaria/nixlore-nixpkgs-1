From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: missing ocm-dir applys also from 26.0.8 onward
Date: Sat, 09 Dec 2023 13:01:33 +0000
Message-ID: <266935.c1848403378@nixpkgs.nixlore.dev>
In-Reply-To: <266935@nixpkgs.nixlore.dev>
References: <266935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266935#issuecomment-1848403378
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-266935-to-release-23.05 origin/release-23.05
cd .worktree/backport-266935-to-release-23.05
git switch --create backport-266935-to-release-23.05
git cherry-pick -x 71dd9c3d538195abdcdaf6b1afdcf72193dcaf0a
```
