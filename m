From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: 17.2.1 -> 18.0.0
Date: Sun, 18 Feb 2024 11:41:23 +0000
Message-ID: <287492.c1951213826@nixpkgs.nixlore.dev>
In-Reply-To: <287492@nixpkgs.nixlore.dev>
References: <287492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287492#issuecomment-1951213826
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-287492-to-release-23.11 origin/release-23.11
cd .worktree/backport-287492-to-release-23.11
git switch --create backport-287492-to-release-23.11
git cherry-pick -x 3b5e4b9d76ea433477aea67a9fef55e800a9af7e 371e1506ed143ce1fe2e1851abd561de3db3b615
```
