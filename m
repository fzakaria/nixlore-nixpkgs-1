From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.10.5 -> 1.10.6
Date: Wed, 06 Nov 2024 20:04:11 +0000
Message-ID: <354045.c2460668385@nixpkgs.nixlore.dev>
In-Reply-To: <354045@nixpkgs.nixlore.dev>
References: <354045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354045#issuecomment-2460668385
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-354045-to-release-24.05 origin/release-24.05
cd .worktree/backport-354045-to-release-24.05
git switch --create backport-354045-to-release-24.05
git cherry-pick -x 94662991dbd236ab1649c10711a39e1647faf5f7
```
