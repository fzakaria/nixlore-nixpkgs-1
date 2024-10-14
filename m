From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ice-bar: 0.9.0 -> 0.11.9
Date: Mon, 14 Oct 2024 16:57:21 +0000
Message-ID: <348252.c2411790728@nixpkgs.nixlore.dev>
In-Reply-To: <348252@nixpkgs.nixlore.dev>
References: <348252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348252#issuecomment-2411790728
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-348252-to-release-24.05 origin/release-24.05
cd .worktree/backport-348252-to-release-24.05
git switch --create backport-348252-to-release-24.05
git cherry-pick -x b28b324260e4fe13f11056d6684a00f49aabef6f
```
