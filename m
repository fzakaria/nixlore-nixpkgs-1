From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 124.0.2478.80 -> 124.0.2478.97
Date: Wed, 15 May 2024 11:37:38 +0000
Message-ID: <311255.c2112295511@nixpkgs.nixlore.dev>
In-Reply-To: <311255@nixpkgs.nixlore.dev>
References: <311255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311255#issuecomment-2112295511
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-311255-to-release-23.11 origin/release-23.11
cd .worktree/backport-311255-to-release-23.11
git switch --create backport-311255-to-release-23.11
git cherry-pick -x 428378f6fc5c3640e9b6a37a7169783ee47dcbca
```
