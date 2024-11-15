From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: 128.4.2 -> 128.4.3
Date: Fri, 15 Nov 2024 13:08:31 +0000
Message-ID: <356089.c2478775453@nixpkgs.nixlore.dev>
In-Reply-To: <356089@nixpkgs.nixlore.dev>
References: <356089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356089#issuecomment-2478775453
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-356089-to-release-24.05 origin/release-24.05
cd .worktree/backport-356089-to-release-24.05
git switch --create backport-356089-to-release-24.05
git cherry-pick -x b2e2858135d8c95b04e485a9c8e0cd897b926bd6 b8fe9967b53e377f95b7f07c12107d66c3e8cd53
```
