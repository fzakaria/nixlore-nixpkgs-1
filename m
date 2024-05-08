From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.316.0 -> 2.316.1
Date: Wed, 08 May 2024 13:39:40 +0000
Message-ID: <308783.c2100603773@nixpkgs.nixlore.dev>
In-Reply-To: <308783@nixpkgs.nixlore.dev>
References: <308783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308783#issuecomment-2100603773
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-308783-to-release-23.11 origin/release-23.11
cd .worktree/backport-308783-to-release-23.11
git switch --create backport-308783-to-release-23.11
git cherry-pick -x 0c26145381855f72b442c9373fb90b54d02ba3f6
```
