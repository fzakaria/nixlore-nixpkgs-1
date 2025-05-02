From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flitter: 1.1.1 -> 1.1.3
Date: Fri, 02 May 2025 21:40:09 +0000
Message-ID: <376371.c2848165554@nixpkgs.nixlore.dev>
In-Reply-To: <376371@nixpkgs.nixlore.dev>
References: <376371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376371#issuecomment-2848165554
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-376371-to-release-24.11 origin/release-24.11
cd .worktree/backport-376371-to-release-24.11
git switch --create backport-376371-to-release-24.11
git cherry-pick -x 22bf0a213faa7d0308fc006447d543cfb71ad12a
```
