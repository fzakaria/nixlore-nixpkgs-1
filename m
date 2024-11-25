From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesctl: drop
Date: Mon, 25 Nov 2024 02:59:28 +0000
Message-ID: <353788.c2496575689@nixpkgs.nixlore.dev>
In-Reply-To: <353788@nixpkgs.nixlore.dev>
References: <353788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353788#issuecomment-2496575689
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-353788-to-release-24.11 origin/release-24.11
cd .worktree/backport-353788-to-release-24.11
git switch --create backport-353788-to-release-24.11
git cherry-pick -x e9d417cdd14b2bf9dcd09d0a396d6489f898958b
```
