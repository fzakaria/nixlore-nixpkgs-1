From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.8.12 -> 0.4.8.13
Date: Sat, 26 Oct 2024 12:44:43 +0000
Message-ID: <351330.c2439570760@nixpkgs.nixlore.dev>
In-Reply-To: <351330@nixpkgs.nixlore.dev>
References: <351330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351330#issuecomment-2439570760
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-351330-to-release-24.05 origin/release-24.05
cd .worktree/backport-351330-to-release-24.05
git switch --create backport-351330-to-release-24.05
git cherry-pick -x 81a8d9c8923eb03bef1c614a24a281da169301ce
```
