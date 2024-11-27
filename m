From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome-firmware: 46.0 -> 47.0
Date: Wed, 27 Nov 2024 00:15:36 +0000
Message-ID: <354031.c2502319257@nixpkgs.nixlore.dev>
In-Reply-To: <354031@nixpkgs.nixlore.dev>
References: <354031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354031#issuecomment-2502319257
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-354031-to-release-24.11 origin/release-24.11
cd .worktree/backport-354031-to-release-24.11
git switch --create backport-354031-to-release-24.11
git cherry-pick -x 06c1ed782d9c3881ebb9b231fb929d9ce4746431 e7e4f76aebab757d3088071c0aceac2df78a45bb f9337922ac2c84ad509dd392c56f358141071c3f 6bc77c1aaddef5960f946ed6faeba7ac8b71276a
```
