From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.strip-ansi: init at 0.1.1
Date: Mon, 24 Mar 2025 17:27:54 +0000
Message-ID: <391941.c2748890132@nixpkgs.nixlore.dev>
In-Reply-To: <391941@nixpkgs.nixlore.dev>
References: <391941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391941#issuecomment-2748890132
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-391941-to-release-24.11 origin/release-24.11
cd .worktree/backport-391941-to-release-24.11
git switch --create backport-391941-to-release-24.11
git cherry-pick -x a9004e14aaf0569301ace8e58cdf94c928d2e5a5
```
