From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2024.08.06.08.01.stable_00 -> 0.2024.08.13.08.02.stable_04
Date: Wed, 21 Aug 2024 10:12:03 +0000
Message-ID: <336292.c2301677304@nixpkgs.nixlore.dev>
In-Reply-To: <336292@nixpkgs.nixlore.dev>
References: <336292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336292#issuecomment-2301677304
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-336292-to-release-24.05 origin/release-24.05
cd .worktree/backport-336292-to-release-24.05
git switch --create backport-336292-to-release-24.05
git cherry-pick -x f60c6bd42f1256aa873565946a888edc49f67fce
```
