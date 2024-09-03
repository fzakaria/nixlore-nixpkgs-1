From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-08-29
Date: Tue, 03 Sep 2024 05:24:02 +0000
Message-ID: <338803.c2325627137@nixpkgs.nixlore.dev>
In-Reply-To: <338803@nixpkgs.nixlore.dev>
References: <338803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338803#issuecomment-2325627137
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-338803-to-release-24.05 origin/release-24.05
cd .worktree/backport-338803-to-release-24.05
git switch --create backport-338803-to-release-24.05
git cherry-pick -x aa4fea2c087e022db3c89a05b61512992f06c320 78bac42cb3c3d67275935829193a58a4f2b75e01
```
