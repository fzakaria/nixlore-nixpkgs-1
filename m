From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij: 0.40.0 -> 0.40.1
Date: Thu, 02 May 2024 08:11:49 +0000
Message-ID: <308457.c2089864196@nixpkgs.nixlore.dev>
In-Reply-To: <308457@nixpkgs.nixlore.dev>
References: <308457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308457#issuecomment-2089864196
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-308457-to-release-23.11 origin/release-23.11
cd .worktree/backport-308457-to-release-23.11
git switch --create backport-308457-to-release-23.11
git cherry-pick -x 8a19b4996de8e7b9b32a1db15015e44f88400427
```
