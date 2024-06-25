From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix mkEnableOption usage
Date: Tue, 25 Jun 2024 20:42:42 +0000
Message-ID: <316977.c2189933557@nixpkgs.nixlore.dev>
In-Reply-To: <316977@nixpkgs.nixlore.dev>
References: <316977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316977#issuecomment-2189933557
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-316977-to-release-24.05 origin/release-24.05
cd .worktree/backport-316977-to-release-24.05
git switch --create backport-316977-to-release-24.05
git cherry-pick -x 7d8742da87c1b06cd6db5eba1fe5a2cf8a7b2568
```
