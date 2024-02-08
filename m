From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: 10.5.1 -> 11.0.2
Date: Thu, 08 Feb 2024 08:06:42 +0000
Message-ID: <287173.c1933547493@nixpkgs.nixlore.dev>
In-Reply-To: <287173@nixpkgs.nixlore.dev>
References: <287173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287173#issuecomment-1933547493
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-287173-to-release-23.11 origin/release-23.11
cd .worktree/backport-287173-to-release-23.11
git switch --create backport-287173-to-release-23.11
git cherry-pick -x 115af2f3b17d5f5614e8b1ee8dec0a038ebed7bc
```
