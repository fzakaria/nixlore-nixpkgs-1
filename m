From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-dns: 3.3.5 -> 3.3.6
Date: Thu, 13 Jun 2024 06:16:44 +0000
Message-ID: <319334.c2164556294@nixpkgs.nixlore.dev>
In-Reply-To: <319334@nixpkgs.nixlore.dev>
References: <319334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319334#issuecomment-2164556294
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-319334-to-release-23.11 origin/release-23.11
cd .worktree/backport-319334-to-release-23.11
git switch --create backport-319334-to-release-23.11
git cherry-pick -x e67116cda691a38f5c4f8cc20069e2223288f460 5e57e65ce4295a22fa7c36cf99e5233586773383
```
