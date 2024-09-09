From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: 1.23.3 -> 1.23.4
Date: Mon, 09 Sep 2024 22:22:00 +0000
Message-ID: <332728.c2339256245@nixpkgs.nixlore.dev>
In-Reply-To: <332728@nixpkgs.nixlore.dev>
References: <332728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332728#issuecomment-2339256245
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-332728-to-release-24.05 origin/release-24.05
cd .worktree/backport-332728-to-release-24.05
git switch --create backport-332728-to-release-24.05
git cherry-pick -x 8d7c0f47a6f154fc8836476f2bd078b540125a90
```
