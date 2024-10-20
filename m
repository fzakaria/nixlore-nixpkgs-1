From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yggdrasil: 0.5.8 -> 0.5.9
Date: Sun, 20 Oct 2024 08:01:01 +0000
Message-ID: <349918.c2424715588@nixpkgs.nixlore.dev>
In-Reply-To: <349918@nixpkgs.nixlore.dev>
References: <349918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349918#issuecomment-2424715588
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-349918-to-release-24.05 origin/release-24.05
cd .worktree/backport-349918-to-release-24.05
git switch --create backport-349918-to-release-24.05
git cherry-pick -x 0653083b486f897a5794d9d9cb888735b4ff4083
```
