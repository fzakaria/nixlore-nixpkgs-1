From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: fix process job with author id argument
Date: Sat, 17 May 2025 21:06:26 +0000
Message-ID: <408140.c2888583938@nixpkgs.nixlore.dev>
In-Reply-To: <408140@nixpkgs.nixlore.dev>
References: <408140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408140#issuecomment-2888583938
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-408140-to-release-25.05 origin/release-25.05
cd .worktree/backport-408140-to-release-25.05
git switch --create backport-408140-to-release-25.05
git cherry-pick -x 57d82741184416b1ebecb2fa9627cb10b308b3cc
```
