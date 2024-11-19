From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible_2_15: drop, ansible: 2.17.5 -> 2.17.6
Date: Tue, 19 Nov 2024 00:16:50 +0000
Message-ID: <354258.c2484439945@nixpkgs.nixlore.dev>
In-Reply-To: <354258@nixpkgs.nixlore.dev>
References: <354258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354258#issuecomment-2484439945
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-354258-to-release-24.05 origin/release-24.05
cd .worktree/backport-354258-to-release-24.05
git switch --create backport-354258-to-release-24.05
git cherry-pick -x 132b5f592df2a16609270eb53153f86de630641e 70266f1d0be27ee4f2feeb63b041aaf3d42b7147
```
