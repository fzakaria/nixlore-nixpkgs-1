From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_latest: 3.102.1 -> 3.103
Date: Fri, 02 Aug 2024 15:19:35 +0000
Message-ID: <331763.c2265632115@nixpkgs.nixlore.dev>
In-Reply-To: <331763@nixpkgs.nixlore.dev>
References: <331763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331763#issuecomment-2265632115
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331763-to-release-24.05 origin/release-24.05
cd .worktree/backport-331763-to-release-24.05
git switch --create backport-331763-to-release-24.05
git cherry-pick -x 91b406a073f91e4ce408053648997ef3b6b074d0
```
