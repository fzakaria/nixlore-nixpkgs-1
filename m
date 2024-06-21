From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] youtrack: 2024.1.32323 -> 2024.2.34646
Date: Fri, 21 Jun 2024 08:48:02 +0000
Message-ID: <319751.c2182304163@nixpkgs.nixlore.dev>
In-Reply-To: <319751@nixpkgs.nixlore.dev>
References: <319751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319751#issuecomment-2182304163
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-319751-to-release-24.05 origin/release-24.05
cd .worktree/backport-319751-to-release-24.05
git switch --create backport-319751-to-release-24.05
git cherry-pick -x ced37877897b0e820112ac627330c7f457ca77c8 4e5dda64e96c6028ecb3d3a7534569d27764117a
```
