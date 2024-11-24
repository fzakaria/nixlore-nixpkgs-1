From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.9.25 -> 2.0.1
Date: Sun, 24 Nov 2024 09:44:23 +0000
Message-ID: <351772.c2495893560@nixpkgs.nixlore.dev>
In-Reply-To: <351772@nixpkgs.nixlore.dev>
References: <351772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351772#issuecomment-2495893560
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-351772-to-release-24.05 origin/release-24.05
cd .worktree/backport-351772-to-release-24.05
git switch --create backport-351772-to-release-24.05
git cherry-pick -x 2c60d1d87999924b09dae4d183b072221eb0f6e2 9e346f67c17b15d4fa38ffbcca7c48d2800a1fe6
```
