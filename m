From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firefox: 130.0 -> 130.0.1
Date: Mon, 16 Sep 2024 23:17:28 +0000
Message-ID: <342356.c2354193488@nixpkgs.nixlore.dev>
In-Reply-To: <342356@nixpkgs.nixlore.dev>
References: <342356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342356#issuecomment-2354193488
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-342356-to-release-24.05 origin/release-24.05
cd .worktree/backport-342356-to-release-24.05
git switch --create backport-342356-to-release-24.05
git cherry-pick -x 0620234cbd19d12448aed5f8ed5eb5f3681fbd86 cdb8bca08cf6ca145da8ca9ab57d4b8c3f98c059
```
