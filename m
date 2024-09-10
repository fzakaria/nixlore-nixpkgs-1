From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.9.9 -> 1.10.0
Date: Tue, 10 Sep 2024 04:48:24 +0000
Message-ID: <338893.c2339602129@nixpkgs.nixlore.dev>
In-Reply-To: <338893@nixpkgs.nixlore.dev>
References: <338893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338893#issuecomment-2339602129
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-338893-to-release-24.05 origin/release-24.05
cd .worktree/backport-338893-to-release-24.05
git switch --create backport-338893-to-release-24.05
git cherry-pick -x 7e7df1ade90bfe2468e7282c8ab0e64eea61abd9
```
