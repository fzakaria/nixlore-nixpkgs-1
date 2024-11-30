From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Release 24.11
Date: Sat, 30 Nov 2024 14:56:17 +0000
Message-ID: <359948.c2508986610@nixpkgs.nixlore.dev>
In-Reply-To: <359948@nixpkgs.nixlore.dev>
References: <359948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359948#issuecomment-2508986610
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-359948-to-release-24.11 origin/release-24.11
cd .worktree/backport-359948-to-release-24.11
git switch --create backport-359948-to-release-24.11
git cherry-pick -x a0559c7b2bf243978a759fdaceb8507d9a04e657
```
