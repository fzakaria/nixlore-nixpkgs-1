From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 0.40.0 -> 0.41.1
Date: Thu, 26 Sep 2024 17:58:02 +0000
Message-ID: <343360.c2377599081@nixpkgs.nixlore.dev>
In-Reply-To: <343360@nixpkgs.nixlore.dev>
References: <343360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343360#issuecomment-2377599081
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343360-to-release-24.05 origin/release-24.05
cd .worktree/backport-343360-to-release-24.05
git switch --create backport-343360-to-release-24.05
git cherry-pick -x 1bbe1fee60c10d628efbc639783197d1020c5463
```
