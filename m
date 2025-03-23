From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: 2025a -> 2025b
Date: Sun, 23 Mar 2025 17:49:29 +0000
Message-ID: <392286.c2746336988@nixpkgs.nixlore.dev>
In-Reply-To: <392286@nixpkgs.nixlore.dev>
References: <392286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392286#issuecomment-2746336988
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-392286-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-392286-to-staging-24.11
git switch --create backport-392286-to-staging-24.11
git cherry-pick -x 0e22650f6956c978a4dc68bfb3bb8c40b78070c1
```
