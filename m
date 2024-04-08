From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundtracker: 1.0.4 -> 1.0.5
Date: Mon, 08 Apr 2024 14:37:18 +0000
Message-ID: <296918.c2042926517@nixpkgs.nixlore.dev>
In-Reply-To: <296918@nixpkgs.nixlore.dev>
References: <296918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296918#issuecomment-2042926517
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-296918-to-release-23.11 origin/release-23.11
cd .worktree/backport-296918-to-release-23.11
git switch --create backport-296918-to-release-23.11
git cherry-pick -x a52b5fe314918b51b4fab12eb586b8a45e328430 c197e3f04115637a3829357fde0924cfd305bf6d
```
