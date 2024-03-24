From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 123.0.1-1 -> 124.0.1-1
Date: Sun, 24 Mar 2024 00:16:05 +0000
Message-ID: <298421.c2016640694@nixpkgs.nixlore.dev>
In-Reply-To: <298421@nixpkgs.nixlore.dev>
References: <298421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298421#issuecomment-2016640694
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-298421-to-release-23.11 origin/release-23.11
cd .worktree/backport-298421-to-release-23.11
git switch --create backport-298421-to-release-23.11
git cherry-pick -x 55cbcb5a9cd5c573d03b7ee1ce9a9e87a91e7eb6
```
