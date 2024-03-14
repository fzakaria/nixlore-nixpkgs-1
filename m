From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.75.0 -> 0.75.2
Date: Thu, 14 Mar 2024 11:34:09 +0000
Message-ID: <295838.c1997243853@nixpkgs.nixlore.dev>
In-Reply-To: <295838@nixpkgs.nixlore.dev>
References: <295838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295838#issuecomment-1997243853
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-295838-to-release-23.11 origin/release-23.11
cd .worktree/backport-295838-to-release-23.11
git switch --create backport-295838-to-release-23.11
git cherry-pick -x 12b51fe617455ade41e8d57d95fbbfd2c37a2fb9
```
