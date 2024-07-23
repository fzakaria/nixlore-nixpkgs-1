From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.libknot: 3.3.7 -> 3.3.8
Date: Tue, 23 Jul 2024 19:54:45 +0000
Message-ID: <329160.c2246174888@nixpkgs.nixlore.dev>
In-Reply-To: <329160@nixpkgs.nixlore.dev>
References: <329160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329160#issuecomment-2246174888
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-329160-to-release-24.05 origin/release-24.05
cd .worktree/backport-329160-to-release-24.05
git switch --create backport-329160-to-release-24.05
git cherry-pick -x 976ead65c8840afabeda804af90db9d12a56c674 bfdda83429563a73252ace0c980b4b10282d9fd8
```
