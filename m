From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: 5.8.1 -> 6.0.3
Date: Mon, 26 Aug 2024 13:40:22 +0000
Message-ID: <325443.c2310245824@nixpkgs.nixlore.dev>
In-Reply-To: <325443@nixpkgs.nixlore.dev>
References: <325443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325443#issuecomment-2310245824
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-325443-to-release-24.05 origin/release-24.05
cd .worktree/backport-325443-to-release-24.05
git switch --create backport-325443-to-release-24.05
git cherry-pick -x a852d3de67e7660446f61191739e88486eea9bed
```
