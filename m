From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 27.0 -> 27.1
Date: Mon, 17 Jun 2024 21:04:30 +0000
Message-ID: <320559.c2174421640@nixpkgs.nixlore.dev>
In-Reply-To: <320559@nixpkgs.nixlore.dev>
References: <320559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320559#issuecomment-2174421640
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-320559-to-release-23.11 origin/release-23.11
cd .worktree/backport-320559-to-release-23.11
git switch --create backport-320559-to-release-23.11
git cherry-pick -x d6e9159112b3f5a8a25edecf5325dade3e982104
```
