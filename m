From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: 11.18.1 -> 11.19.0
Date: Mon, 07 Oct 2024 18:57:08 +0000
Message-ID: <346129.c2397659923@nixpkgs.nixlore.dev>
In-Reply-To: <346129@nixpkgs.nixlore.dev>
References: <346129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346129#issuecomment-2397659923
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-346129-to-release-24.05 origin/release-24.05
cd .worktree/backport-346129-to-release-24.05
git switch --create backport-346129-to-release-24.05
git cherry-pick -x 94b5ecfb9502a5290583f86fe9ce04df5ba800ae
```
