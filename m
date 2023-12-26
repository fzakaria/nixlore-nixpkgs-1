From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 1.3.22 -> 1.4.1
Date: Tue, 26 Dec 2023 00:34:58 +0000
Message-ID: <273932.c1869167823@nixpkgs.nixlore.dev>
In-Reply-To: <273932@nixpkgs.nixlore.dev>
References: <273932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273932#issuecomment-1869167823
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-273932-to-release-23.11 origin/release-23.11
cd .worktree/backport-273932-to-release-23.11
git switch --create backport-273932-to-release-23.11
git cherry-pick -x 7a9b7e9eec44e725cb97a3d446f7a0bcb0ba7654
```
