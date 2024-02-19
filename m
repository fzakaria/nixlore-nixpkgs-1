From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dayon: 13.0.1 -> 13.0.2
Date: Mon, 19 Feb 2024 09:13:59 +0000
Message-ID: <289871.c1952008528@nixpkgs.nixlore.dev>
In-Reply-To: <289871@nixpkgs.nixlore.dev>
References: <289871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289871#issuecomment-1952008528
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-289871-to-release-23.11 origin/release-23.11
cd .worktree/backport-289871-to-release-23.11
git switch --create backport-289871-to-release-23.11
git cherry-pick -x b64a158a9c8722445e1222d85e83adc1ea3bd920
```
