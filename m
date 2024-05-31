From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargazer: 1.1.0 -> 1.2.1
Date: Fri, 31 May 2024 10:57:29 +0000
Message-ID: <314618.c2141769702@nixpkgs.nixlore.dev>
In-Reply-To: <314618@nixpkgs.nixlore.dev>
References: <314618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314618#issuecomment-2141769702
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-314618-to-release-23.11 origin/release-23.11
cd .worktree/backport-314618-to-release-23.11
git switch --create backport-314618-to-release-23.11
git cherry-pick -x 43b1df204b746fcc7682d88d4f3a23909346d6c7
```
