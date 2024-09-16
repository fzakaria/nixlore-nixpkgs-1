From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbird: remove misuzu as maintainer
Date: Mon, 16 Sep 2024 08:52:39 +0000
Message-ID: <341812.c2352343286@nixpkgs.nixlore.dev>
In-Reply-To: <341812@nixpkgs.nixlore.dev>
References: <341812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341812#issuecomment-2352343286
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-341812-to-release-24.05 origin/release-24.05
cd .worktree/backport-341812-to-release-24.05
git switch --create backport-341812-to-release-24.05
git cherry-pick -x ad3c462a6ecdabfaa0ae4f5d694ba3f299247b96 2505777e0c90e4ae553b40033dfd931aaa442ea5
```
