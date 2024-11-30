From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-graph: unstable-23-01-14 -> 0.6.0
Date: Sat, 30 Nov 2024 05:32:43 +0000
Message-ID: <359806.c2508840836@nixpkgs.nixlore.dev>
In-Reply-To: <359806@nixpkgs.nixlore.dev>
References: <359806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359806#issuecomment-2508840836
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-359806-to-release-24.05 origin/release-24.05
cd .worktree/backport-359806-to-release-24.05
git switch --create backport-359806-to-release-24.05
git cherry-pick -x c0f23c4e5d54491c10f4504b66dee9c3dc36f495 d1fc66799f00ac2143235426db3a446edd4ffdd9
```
