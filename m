From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/release-notes: init wiki section
Date: Fri, 29 Nov 2024 10:22:10 +0000
Message-ID: <360006.c2507509463@nixpkgs.nixlore.dev>
In-Reply-To: <360006@nixpkgs.nixlore.dev>
References: <360006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360006#issuecomment-2507509463
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-360006-to-release-24.11 origin/release-24.11
cd .worktree/backport-360006-to-release-24.11
git switch --create backport-360006-to-release-24.11
git cherry-pick -x 319cef6187b1182af30f8bc409aba465611dabf3
```
