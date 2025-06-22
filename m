From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddnet: 19.2.1 -> 19.3
Date: Sun, 22 Jun 2025 10:45:09 +0000
Message-ID: <418950.c2994115973@nixpkgs.nixlore.dev>
In-Reply-To: <418950@nixpkgs.nixlore.dev>
References: <418950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418950#issuecomment-2994115973
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-418950-to-release-25.05 origin/release-25.05
cd .worktree/backport-418950-to-release-25.05
git switch --create backport-418950-to-release-25.05
git cherry-pick -x a412cc450a1bbeae9130ba35730ddcfbde561cd5
```
