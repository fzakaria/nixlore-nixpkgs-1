From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.19.1 -> 0.19.2
Date: Sat, 15 Feb 2025 10:29:39 +0000
Message-ID: <382223.c2660860805@nixpkgs.nixlore.dev>
In-Reply-To: <382223@nixpkgs.nixlore.dev>
References: <382223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382223#issuecomment-2660860805
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-382223-to-release-24.11 origin/release-24.11
cd .worktree/backport-382223-to-release-24.11
git switch --create backport-382223-to-release-24.11
git cherry-pick -x 23c5bd55d4b41c7c55f46c259a1e769ff04ee2c4
```
