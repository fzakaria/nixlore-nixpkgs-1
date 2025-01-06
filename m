From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: 0.19.0 -> 0.20.0
Date: Mon, 06 Jan 2025 13:05:55 +0000
Message-ID: <371431.c2573073755@nixpkgs.nixlore.dev>
In-Reply-To: <371431@nixpkgs.nixlore.dev>
References: <371431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371431#issuecomment-2573073755
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-371431-to-release-24.11 origin/release-24.11
cd .worktree/backport-371431-to-release-24.11
git switch --create backport-371431-to-release-24.11
git cherry-pick -x b5fe94c6c4062428205c658c71fa251c50365433
```
