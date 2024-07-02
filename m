From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspeedcube: 1.0.6 -> 1.0.7
Date: Tue, 02 Jul 2024 21:09:41 +0000
Message-ID: <319339.c2204429323@nixpkgs.nixlore.dev>
In-Reply-To: <319339@nixpkgs.nixlore.dev>
References: <319339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319339#issuecomment-2204429323
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-319339-to-release-24.05 origin/release-24.05
cd .worktree/backport-319339-to-release-24.05
git switch --create backport-319339-to-release-24.05
git cherry-pick -x cd2255b9ed83c95b7aa474af122245af98be71eb
```
