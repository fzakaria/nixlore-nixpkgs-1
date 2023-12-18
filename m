From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop (aarch64) : 6.40.0 -> 6.42.0
Date: Mon, 18 Dec 2023 06:33:27 +0000
Message-ID: <274986.c1859635736@nixpkgs.nixlore.dev>
In-Reply-To: <274986@nixpkgs.nixlore.dev>
References: <274986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274986#issuecomment-1859635736
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-274986-to-release-23.11 origin/release-23.11
cd .worktree/backport-274986-to-release-23.11
git switch --create backport-274986-to-release-23.11
git cherry-pick -x 102d9fe5fd58bb3b2d920079e9f20d8da01be28f
```
