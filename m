From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker: 2.6.0 -> 2.7.0
Date: Fri, 19 Jul 2024 16:04:38 +0000
Message-ID: <328330.c2239519175@nixpkgs.nixlore.dev>
In-Reply-To: <328330@nixpkgs.nixlore.dev>
References: <328330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328330#issuecomment-2239519175
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-328330-to-release-24.05 origin/release-24.05
cd .worktree/backport-328330-to-release-24.05
git switch --create backport-328330-to-release-24.05
git cherry-pick -x adf2eb40620db802f576290cb4288ef464598da3
```
