From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antares: 0.7.24 -> 0.7.28
Date: Tue, 27 Aug 2024 19:16:12 +0000
Message-ID: <335924.c2313327314@nixpkgs.nixlore.dev>
In-Reply-To: <335924@nixpkgs.nixlore.dev>
References: <335924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335924#issuecomment-2313327314
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-335924-to-release-24.05 origin/release-24.05
cd .worktree/backport-335924-to-release-24.05
git switch --create backport-335924-to-release-24.05
git cherry-pick -x 5c764c21d8ee0e6a795329a6a6b4927eb0930471
```
