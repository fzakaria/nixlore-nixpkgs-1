From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tt-rss: add phpPackage option
Date: Wed, 07 Feb 2024 22:20:28 +0000
Message-ID: <277137.c1933032948@nixpkgs.nixlore.dev>
In-Reply-To: <277137@nixpkgs.nixlore.dev>
References: <277137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277137#issuecomment-1933032948
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-277137-to-release-23.11 origin/release-23.11
cd .worktree/backport-277137-to-release-23.11
git switch --create backport-277137-to-release-23.11
git cherry-pick -x 106626b8d7fb3708e72d566d843fa78f0a294022
```
