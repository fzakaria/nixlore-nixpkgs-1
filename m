From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.11.0 -> 22.12.0
Date: Wed, 25 Dec 2024 21:07:05 +0000
Message-ID: <361565.c2562000071@nixpkgs.nixlore.dev>
In-Reply-To: <361565@nixpkgs.nixlore.dev>
References: <361565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361565#issuecomment-2562000071
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-361565-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-361565-to-staging-24.11
git switch --create backport-361565-to-staging-24.11
git cherry-pick -x e4f44407a7a9a5561cd6b589a6d27e7a8f91a720
```
