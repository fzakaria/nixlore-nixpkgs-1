From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: 0.5.20 -> 0.5.21
Date: Fri, 07 Jun 2024 13:05:58 +0000
Message-ID: <317381.c2154798787@nixpkgs.nixlore.dev>
In-Reply-To: <317381@nixpkgs.nixlore.dev>
References: <317381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317381#issuecomment-2154798787
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-317381-to-release-24.05 origin/release-24.05
cd .worktree/backport-317381-to-release-24.05
git switch --create backport-317381-to-release-24.05
git cherry-pick -x b372c26a427ecff485633ade6b2364cfbaee1d64
```
