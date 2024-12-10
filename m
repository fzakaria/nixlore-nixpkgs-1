From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: 4.0.10.2544 -> 4.0.11.2680
Date: Tue, 10 Dec 2024 16:54:19 +0000
Message-ID: <362549.c2532279197@nixpkgs.nixlore.dev>
In-Reply-To: <362549@nixpkgs.nixlore.dev>
References: <362549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362549#issuecomment-2532279197
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-362549-to-release-24.11 origin/release-24.11
cd .worktree/backport-362549-to-release-24.11
git switch --create backport-362549-to-release-24.11
git cherry-pick -x 93a5e4a31a80af5c6f635181b70aadf9ff14ea96
```
