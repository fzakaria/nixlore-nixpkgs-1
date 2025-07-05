From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pluto: 5.21.7 -> 5.21.8
Date: Sat, 05 Jul 2025 09:53:11 +0000
Message-ID: <420303.c3038642069@nixpkgs.nixlore.dev>
In-Reply-To: <420303@nixpkgs.nixlore.dev>
References: <420303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420303#issuecomment-3038642069
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420303-to-release-25.05 origin/release-25.05
cd .worktree/backport-420303-to-release-25.05
git switch --create backport-420303-to-release-25.05
git cherry-pick -x a7787dbed497da50ed47a8067b7ba3dcf8bcd145
```
