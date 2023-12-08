From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {tor,mullvad}-browser: add missing libGL required for wayland
Date: Fri, 08 Dec 2023 11:31:46 +0000
Message-ID: <269889.c1847024795@nixpkgs.nixlore.dev>
In-Reply-To: <269889@nixpkgs.nixlore.dev>
References: <269889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269889#issuecomment-1847024795
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-269889-to-release-23.11 origin/release-23.11
cd .worktree/backport-269889-to-release-23.11
git switch --create backport-269889-to-release-23.11
git cherry-pick -x 2c477ed32d3451ce750c4e58567f2a5b42ff3684 d9b5076e336ed9e77eeae963d7066c8dc2d4a4ed
```
