From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix nvidia container toolkit docker contamination
Date: Thu, 22 Aug 2024 16:40:34 +0000
Message-ID: <331071.c2305198302@nixpkgs.nixlore.dev>
In-Reply-To: <331071@nixpkgs.nixlore.dev>
References: <331071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331071#issuecomment-2305198302
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331071-to-release-24.05 origin/release-24.05
cd .worktree/backport-331071-to-release-24.05
git switch --create backport-331071-to-release-24.05
git cherry-pick -x df2df4c3a61bb110694e00cde38d871c7761bc08 f7b4d57421d67baf096e0b46168699e774067812 058e8f5ef11cd5291cf03aa4a886e475cf7bdd71
```
