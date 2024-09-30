From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: 0.3.6 -> 0.3.10
Date: Mon, 30 Sep 2024 13:35:33 +0000
Message-ID: <345382.c2383216391@nixpkgs.nixlore.dev>
In-Reply-To: <345382@nixpkgs.nixlore.dev>
References: <345382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345382#issuecomment-2383216391
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-345382-to-release-24.05 origin/release-24.05
cd .worktree/backport-345382-to-release-24.05
git switch --create backport-345382-to-release-24.05
git cherry-pick -x fdf1280a9240545fbdb481447c6f9f4f537c7d28
```
