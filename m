From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {,ungoogled-}chromium: 119.0.6045.105 -> 119.0.6045.123
Date: Sun, 12 Nov 2023 01:59:40 +0000
Message-ID: <266871.c1806974564@nixpkgs.nixlore.dev>
In-Reply-To: <266871@nixpkgs.nixlore.dev>
References: <266871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266871#issuecomment-1806974564
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-266871-to-release-23.05 origin/release-23.05
cd .worktree/backport-266871-to-release-23.05
git checkout -b backport-266871-to-release-23.05
ancref=$(git merge-base 18c1b4fa2f63a95714ff291d77a962a82afd9fdc 37f3260f557283c0263dd54e9c5340afaa2ccf43)
git cherry-pick -x $ancref..37f3260f557283c0263dd54e9c5340afaa2ccf43
```
