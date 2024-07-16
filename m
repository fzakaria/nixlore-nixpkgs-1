From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan2: 2.19.4 -> 2.19.5; botan3: 3.4.0 -> 3.5.0
Date: Tue, 16 Jul 2024 15:15:15 +0000
Message-ID: <327621.c2231193595@nixpkgs.nixlore.dev>
In-Reply-To: <327621@nixpkgs.nixlore.dev>
References: <327621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327621#issuecomment-2231193595
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-327621-to-release-24.05 origin/release-24.05
cd .worktree/backport-327621-to-release-24.05
git switch --create backport-327621-to-release-24.05
git cherry-pick -x a54456637b96bfa7cd2d3ca837c67bdc0c913b51 4e5416b094a0c64e6c9ab97891247f06e42519c1
```
